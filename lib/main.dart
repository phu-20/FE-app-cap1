import 'package:flutter/material.dart';

void main() {
  runApp(const TrafficRescueApp());
}

class TrafficRescueApp extends StatelessWidget {
  const TrafficRescueApp({super.key});

  static const Color primaryPurple = Color(0xFF6C63FF);

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: primaryPurple),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryPurple, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryPurple,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          minimumSize: const Size.fromHeight(48),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      cardTheme: CardThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 1,
        margin: const EdgeInsets.symmetric(vertical: 8),
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Traffic Rescue',
      theme: theme,
      initialRoute: Routes.rescueRequest,
      routes: {
        Routes.login: (c) => const LoginScreen(),
        Routes.register: (c) => const RegisterScreen(),
        Routes.profile: (c) => const ProfileScreen(),
        Routes.vehicles: (c) => const VehiclesScreen(),
        Routes.resetPassword: (c) => const ResetPasswordScreen(),
        Routes.rescueRequest: (c) => const EmergencyRequestScreen(),
        Routes.providers: (c) => const ProvidersListScreen(),
        Routes.providerDetails: (c) => const ProviderDetailsScreen(),
        Routes.activeRequest: (c) => const ActiveRequestScreen(),
        Routes.requestStatus: (c) => const RequestStatusScreen(),
        Routes.cancelRequest: (c) => const CancelRequestScreen(),
      },
    );
  }
}

class Routes {
  static const String login = '/';
  static const String register = '/register';
  static const String profile = '/profile';
  static const String vehicles = '/vehicles';
  static const String resetPassword = '/reset';
  static const String rescueRequest = '/rescue/request';
  static const String providers = '/providers';
  static const String providerDetails = '/providers/details';
  static const String activeRequest = '/rescue/active';
  static const String requestStatus = '/rescue/status';
  static const String cancelRequest = '/rescue/cancel';
}

// Reusable widgets
class CustomInputField extends StatelessWidget {
  final String label;
  final String? hint;
  final bool obscure;
  final TextInputType? keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  const CustomInputField({
    super.key,
    required this.label,
    this.hint,
    this.obscure = false,
    this.keyboardType,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keyboardType,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}

class SocialButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback? onPressed;
  const SocialButton({super.key, required this.icon, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(text),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

class InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? value;
  const InfoTile({super.key, required this.icon, required this.title, this.value});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(backgroundColor: Colors.grey.shade100, child: Icon(icon, color: Colors.black87)),
      title: Text(title),
      subtitle: Text(value ?? ''),
      contentPadding: const EdgeInsets.symmetric(horizontal: 0),
    );
  }
}

class VehicleCard extends StatelessWidget {
  final String title;
  final String subtitleTop; // e.g., type
  final String subtitleBottom; // e.g., license
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  const VehicleCard({
    super.key,
    required this.title,
    required this.subtitleTop,
    required this.subtitleBottom,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            CircleAvatar(radius: 18, backgroundColor: Colors.grey.shade200, child: const Icon(Icons.directions_car)),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: Theme.of(context).textTheme.titleMedium)),
          ]),
          const SizedBox(height: 8),
          Text(subtitleTop, style: Theme.of(context).textTheme.bodySmall),
          Text(subtitleBottom, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 12),
          Row(children: [
            TextButton.icon(onPressed: onEdit, icon: const Icon(Icons.edit, size: 18), label: const Text('Edit')),
            const SizedBox(width: 8),
            TextButton.icon(onPressed: onDelete, icon: const Icon(Icons.delete, color: Colors.red, size: 18), label: const Text('Delete')),
          ])
        ]),
      ),
    );
  }
}

// Screens
// 6 NEW RESCUE FLOW SCREENS -------------------------------------------------
class EmergencyRequestScreen extends StatefulWidget {
  const EmergencyRequestScreen({super.key});

  @override
  State<EmergencyRequestScreen> createState() => _EmergencyRequestScreenState();
}

class _EmergencyRequestScreenState extends State<EmergencyRequestScreen> {
  final List<String> vehicles = const ['Select a vehicle', 'Toyota Camry', 'Honda CBR'];
  String selected = 'Select a vehicle';
  final issues = const [
    Icons.local_gas_station,
    Icons.tire_repair,
    Icons.battery_alert_outlined,
    Icons.build,
    Icons.warning_amber_outlined,
    Icons.help_outline,
  ];
  final issueLabels = const ['Out of Gas', 'Flat Tire', 'Dead Battery', 'Engine Failure', 'Accident', 'Other Issue'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Rescue Request')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Text('Request Roadside Assistance', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Text('Please provide details about your emergency situation', style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    initialValue: selected,
                    items: vehicles.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                    onChanged: (v) => setState(() => selected = v ?? selected),
                    decoration: const InputDecoration(labelText: 'Select Vehicle'),
                  ),
                  const SizedBox(height: 16),
                  Text("What's the issue?", style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 12),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 3.8, crossAxisSpacing: 12, mainAxisSpacing: 12),
                    itemCount: issues.length,
                    itemBuilder: (c, i) => OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      child: Row(children: [Icon(issues[i]), const SizedBox(width: 10), Flexible(child: Text(issueLabels[i]))]),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text('Description'),
                  const SizedBox(height: 8),
                  TextFormField(
                    maxLines: 5,
                    decoration: const InputDecoration(hintText: 'Please provide more details about your issue...'),
                  ),
                  const SizedBox(height: 16),
                  const Text('Your Location'),
                  const SizedBox(height: 8),
                  Text('Current location (GPS)', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Container(height: 140, alignment: Alignment.center, decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(12)), child: const Text('Map would be displayed here')),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(onPressed: () => Navigator.pushNamed(context, Routes.providers), icon: const Icon(Icons.send), label: const Text('Send Rescue Request')),
                  const SizedBox(height: 12),
                  Card(color: Colors.amber.shade50, child: ListTile(leading: const Icon(Icons.info_outline), title: const Text('Emergency Situation?'), subtitle: const Text('If you\'re in an emergency or dangerous situation, please call emergency services at 113 (Police) or 115 (Ambulance) first.'))),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ProvidersListScreen extends StatelessWidget {
  const ProvidersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Find Service Providers')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(children: [
                    Expanded(child: TextField(decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: 'Search providers...', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))))),
                    const SizedBox(width: 12),
                    OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.filter_list), label: const Text('Filter')),
                    const SizedBox(width: 8),
                    IconButton(onPressed: () {}, icon: const Icon(Icons.view_list)),
                    IconButton(onPressed: () {}, icon: const Icon(Icons.map)),
                  ]),
                ),
              ),
              const SizedBox(height: 8),
              ...List.generate(5, (i) => _ProviderListCard(onTap: () => Navigator.pushNamed(context, Routes.providerDetails))),
            ]),
          ),
        ),
      ),
    );
  }
}

class _ProviderListCard extends StatelessWidget {
  final VoidCallback onTap;
  const _ProviderListCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: const CircleAvatar(backgroundColor: Colors.black12, child: Icon(Icons.store)),
        title: const Text('Quick Rescue Service'),
        subtitle: Wrap(spacing: 8, children: const [Chip(label: Text('Towing')), Chip(label: Text('Battery Jump')), Chip(label: Text('Tire Change'))]),
        trailing: Column(mainAxisAlignment: MainAxisAlignment.center, children: const [Icon(Icons.location_on_outlined), Text('2.3 km')]),
      ),
    );
  }
}

class ProviderDetailsScreen extends StatelessWidget {
  const ProviderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quick Rescue Service')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(children: [
              ClipRRect(borderRadius: BorderRadius.circular(12), child: Container(height: 140, color: Colors.black12)),
              const SizedBox(height: 12),
              Card(
                child: ListTile(
                  title: const Text('About Provider'),
                  subtitle: const Text('Quick Rescue Service has been providing top-quality roadside assistance for over 10 years...'),
                ),
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    ElevatedButton(onPressed: () => Navigator.pushNamed(context, Routes.activeRequest), child: const Text('Request Service')),
                    const SizedBox(height: 12),
                    Container(height: 120, alignment: Alignment.center, decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(12)), child: const Text('Map preview would be displayed here')),
                  ]),
                ),
              ),
              Card(child: Padding(padding: const EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [Text('Services Offered'), SizedBox(height: 8), _Bullet('Emergency Towing'), _Bullet('Battery Jump Start'), _Bullet('Flat Tire Change'), _Bullet('Fuel Delivery'), _Bullet('Lockout Services'), _Bullet('Minor Mechanical Repairs')]))),
            ]),
          ),
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;
  const _Bullet(this.text);
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Row(children: [const Icon(Icons.check_circle, color: Colors.green), const SizedBox(width: 8), Text(text)]));
}

class ActiveRequestScreen extends StatelessWidget {
  const ActiveRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Active Request')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 12)]),
                    child: Row(children: [
                      const Icon(Icons.access_time, color: TrafficRescueApp.primaryPurple),
                      const SizedBox(width: 8),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [Text('Estimated Arrival'), SizedBox(height: 2), Text('12 minutes', style: TextStyle(fontWeight: FontWeight.w700))])),
                      const SizedBox(width: 12),
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [Text('Distance'), SizedBox(height: 2), Text('3.4  km', style: TextStyle(fontWeight: FontWeight.w700))]),
                      const SizedBox(width: 12),
                      FilledButton.tonal(onPressed: () {}, child: const Icon(Icons.call)),
                    ]),
                  ),
                  const SizedBox(height: 16),
                  Container(height: 160, alignment: Alignment.center, decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(12)), child: const Text('Real-time map would be displayed here')),
                  const SizedBox(height: 12),
                  const Icon(Icons.expand_more),
                  const SizedBox(height: 12),
                  ListTile(title: const Text('John Smith', style: TextStyle(fontWeight: FontWeight.w700)), subtitle: const Text('+1 (555) 123-4567'), trailing: Row(mainAxisSize: MainAxisSize.min, children: const [Icon(Icons.call), SizedBox(width: 6), Text('Call')])),
                  const Divider(),
                  ListTile(leading: const CircleAvatar(child: Icon(Icons.directions_car)), title: const Text('Vehicle'), subtitle: const Text('Tow Truck  •  ABC-1234')),
                  ListTile(leading: const CircleAvatar(child: Icon(Icons.location_on_outlined)), title: const Text('Destination'), subtitle: const Text('Your current location')),
                  const SizedBox(height: 8),
                  Row(children: [
                    TextButton(onPressed: () => Navigator.pushNamed(context, Routes.cancelRequest), child: const Text('Cancel Request')),
                    const Spacer(),
                    FilledButton(onPressed: () => Navigator.pushNamed(context, Routes.requestStatus), child: const Text('View Status')),
                  ])
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RequestStatusScreen extends StatelessWidget {
  const RequestStatusScreen({super.key});

  Widget _entry(String title, String subtitle, String time, {IconData icon = Icons.check_circle, Color color = Colors.green}) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Column(children: [Icon(icon, color: color), Container(width: 2, height: 48, color: Colors.grey.shade300)]),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 4), Text(subtitle)])),
      Text(time, style: Theme.of(null as BuildContext).textTheme?.bodySmall),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Request Status')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(children: [
              Card(child: ListTile(title: const Text('Service Provider'), subtitle: const Text('John Smith\n+1 (555) 123-4567'), trailing: Row(mainAxisSize: MainAxisSize.min, children: const [Icon(Icons.call), SizedBox(width: 6), Text('Call')]))),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text('Status Timeline', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 12),
                    _entry('Request Submitted', 'Your rescue request has been submitted successfully', '10:30 AM'),
                    _entry('Request Accepted', 'A service provider has accepted your request', '10:32 AM'),
                    _entry('Service In Progress', 'The provider is on their way to your location', '10:45 AM', icon: Icons.directions_car, color: TrafficRescueApp.primaryPurple),
                    Padding(padding: const EdgeInsets.only(left: 24), child: TextButton(onPressed: () {}, child: const Text('Track Provider  →'))),
                    _entry('Service Completed', 'The rescue service has been completed successfully', '—', icon: Icons.radio_button_unchecked, color: Colors.grey),
                  ]),
                ),
              ),
              const SizedBox(height: 8),
              Row(children: [TextButton(onPressed: () => Navigator.pushNamed(context, Routes.cancelRequest), child: const Text('Cancel Request')), const Spacer(), FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Back to Dashboard'))])
            ]),
          ),
        ),
      ),
    );
  }
}

class CancelRequestScreen extends StatelessWidget {
  const CancelRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reasons = const [
      'I no longer need assistance',
      'I found another solution',
      'The wait time is too long',
      'I need to reschedule',
      'Provider asked me to cancel',
      'Other reason',
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Cancel Rescue Request')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Card(
              color: Colors.red.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  const ListTile(leading: Icon(Icons.error_outline, color: Colors.red), title: Text('Cancel Rescue Request', style: TextStyle(fontWeight: FontWeight.w700)), subtitle: Text('Are you sure you want to cancel this request?')),
                  const SizedBox(height: 8),
                  const Text('Reason for cancellation (optional)'),
                  const SizedBox(height: 8),
                  ...reasons.map((r) => ListTile(title: Text(r))),
                  const SizedBox(height: 12),
                  Card(color: Colors.white, child: ListTile(title: const Text('Note'), subtitle: const Text('Cancelling a request after a provider has been assigned may result in a cancellation fee, depending on the provider\'s policy.'))),
                  const SizedBox(height: 12),
                  Row(children: [
                    TextButton.icon(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close), label: const Text('Go Back')),
                    const Spacer(),
                    FilledButton(
                      onPressed: () => Navigator.pop(context),
                      style: FilledButton.styleFrom(backgroundColor: Colors.red),
                      child: const Text('Confirm Cancellation'),
                    ),
                  ]),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Text('Create an Account', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text('Sign up for Traffic Rescue services', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black54)),
                  const SizedBox(height: 16),
                  CircleAvatar(radius: 44, backgroundColor: Colors.grey.shade200, child: const Icon(Icons.person, size: 44)),
                  const SizedBox(height: 24),
                  const CustomInputField(label: 'Full Name', hint: 'Enter your full name', prefixIcon: Icon(Icons.person_outline)),
                  const SizedBox(height: 12),
                  const CustomInputField(label: 'Phone Number', hint: 'Enter your phone number', keyboardType: TextInputType.phone, prefixIcon: Icon(Icons.phone_outlined)),
                  const SizedBox(height: 12),
                  const CustomInputField(label: 'Email Address', hint: 'Enter your email', keyboardType: TextInputType.emailAddress, prefixIcon: Icon(Icons.mail_outline)),
                  const SizedBox(height: 12),
                  const CustomInputField(label: 'Password', hint: 'Create a password', obscure: true, suffixIcon: Icon(Icons.visibility_outlined)),
                  const SizedBox(height: 12),
                  const CustomInputField(label: 'Confirm Password', hint: 'Confirm your password', obscure: true, suffixIcon: Icon(Icons.visibility_outlined)),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: () {}, child: const Text('Create Account')),
                  const SizedBox(height: 16),
                  Row(children: const [Expanded(child: Divider()), SizedBox(width: 12), Text('Or continue with'), SizedBox(width: 12), Expanded(child: Divider())]),
                  const SizedBox(height: 12),
                  Row(children: const [
                    Expanded(child: SocialButton(icon: Icons.g_mobiledata, text: 'Google')),
                    SizedBox(width: 12),
                    Expanded(child: SocialButton(icon: Icons.facebook, text: 'Facebook')),
                  ]),
                  const SizedBox(height: 16),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Text('Already have an account? '),
                    InkWell(onTap: () => Navigator.pushReplacementNamed(context, Routes.login), child: const Text('Sign in', style: TextStyle(color: TrafficRescueApp.primaryPurple))),
                  ])
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool remember = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Text('Welcome Back', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text('Sign in to your Traffic Rescue account', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black54)),
                  const SizedBox(height: 24),
                  const CustomInputField(label: 'Email or Phone', hint: 'Enter your email or phone', prefixIcon: Icon(Icons.person_outline)),
                  const SizedBox(height: 12),
                  const CustomInputField(label: 'Password', hint: 'Enter your password', obscure: true, suffixIcon: Icon(Icons.visibility_outlined)),
                  const SizedBox(height: 8),
                  Row(children: [
                    Checkbox(value: remember, onChanged: (v) => setState(() => remember = v ?? false)),
                    const Text('Remember me'),
                    const Spacer(),
                    Flexible(
                      child: InkWell(
                        onTap: () => Navigator.pushNamed(context, Routes.resetPassword),
                        child: const Text('Forgot password?', overflow: TextOverflow.ellipsis),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 8),
                  ElevatedButton(onPressed: () => Navigator.pushNamed(context, Routes.profile), child: const Text('Sign in')),
                  const SizedBox(height: 16),
                  Row(children: const [Expanded(child: Divider()), SizedBox(width: 12), Text('Or continue with'), SizedBox(width: 12), Expanded(child: Divider())]),
                  const SizedBox(height: 12),
                  Row(children: const [
                    Expanded(child: SocialButton(icon: Icons.g_mobiledata, text: 'Google')),
                    SizedBox(width: 12),
                    Expanded(child: SocialButton(icon: Icons.facebook, text: 'Facebook')),
                  ]),
                  const SizedBox(height: 16),
                  Wrap(alignment: WrapAlignment.center, children: [
                    const Text("Don't have an account? "),
                    InkWell(
                      onTap: () => Navigator.pushReplacementNamed(context, Routes.register),
                      child: const Text('Sign up', style: TextStyle(color: TrafficRescueApp.primaryPurple)),
                    ),
                  ])
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  const SizedBox(height: 8),
                  CircleAvatar(radius: 48, backgroundColor: Colors.grey.shade200, child: const Icon(Icons.person, size: 48)),
                  const SizedBox(height: 16),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text('Member since 9/30/2025', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black54)),
                  ]),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.center,
                    child: OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.edit), label: const Text('Edit Profile')),
                  ),
                  const SizedBox(height: 24),
                  const InfoTile(icon: Icons.person_outline, title: 'Full Name', value: ''),
                  const Divider(),
                  const InfoTile(icon: Icons.mail_outline, title: 'Email Address', value: ''),
                  const Divider(),
                  const InfoTile(icon: Icons.phone_outlined, title: 'Phone Number', value: ''),
                  const Divider(),
                  const InfoTile(icon: Icons.location_on_outlined, title: 'Address', value: 'No address provided'),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class VehiclesScreen extends StatefulWidget {
  const VehiclesScreen({super.key});

  @override
  State<VehiclesScreen> createState() => _VehiclesScreenState();
}

class _VehiclesScreenState extends State<VehiclesScreen> {
  final _types = const ['Car', 'Motorcycle', 'Truck'];
  String? _type;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Vehicles'), actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.add), label: const Text('Add Vehicle')),
        )
      ]),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text('Add New Vehicle', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: _type,
                      decoration: const InputDecoration(labelText: 'Vehicle Type'),
                      items: _types.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                      onChanged: (v) => setState(() => _type = v),
                    ),
                    const SizedBox(height: 12),
                    const CustomInputField(label: 'License Plate'),
                    const SizedBox(height: 12),
                    const CustomInputField(label: 'Brand'),
                    const SizedBox(height: 12),
                    const CustomInputField(label: 'Model'),
                    const SizedBox(height: 12),
                    const CustomInputField(label: 'Year', keyboardType: TextInputType.number),
                    const SizedBox(height: 16),
                    Row(children: [
                      OutlinedButton(onPressed: () {}, child: const Text('Cancel')),
                      const SizedBox(width: 12),
                      Expanded(child: ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.add_to_photos), label: const Text('Add Vehicle'))),
                    ])
                  ]),
                ),
              ),
              const SizedBox(height: 12),
              const VehicleCard(title: 'Toyota  Camry  (2020 )', subtitleTop: 'Car', subtitleBottom: 'License: ABC-1234'),
              const VehicleCard(title: 'Honda  CBR  (2021 )', subtitleTop: 'Motorcycle', subtitleBottom: 'License: XYZ-5678'),
            ]),
          ),
        ),
      ),
    );
  }
}

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  int method = 0; // 0 email, 1 sms

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Text('Reset Password', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text('Choose a method to reset your password', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black54)),
                  const SizedBox(height: 16),
                  Row(children: [
                    Expanded(child: _Choice(method == 0, icon: Icons.mail_outline, label: 'Email', onTap: () => setState(() => method = 0))),
                    const SizedBox(width: 12),
                    Expanded(child: _Choice(method == 1, icon: Icons.phone_outlined, label: 'SMS', onTap: () => setState(() => method = 1))),
                  ]),
                  const SizedBox(height: 16),
                  const CustomInputField(label: 'Email Address', hint: 'Enter your email', keyboardType: TextInputType.emailAddress),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: () {}, child: const Text('Send Code')),
                  const SizedBox(height: 16),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Text('Remember your password? '),
                    InkWell(onTap: () => Navigator.popUntil(context, ModalRoute.withName(Routes.login)), child: const Text('Back to login', style: TextStyle(color: TrafficRescueApp.primaryPurple))),
                  ])
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Choice extends StatelessWidget {
  final bool selected;
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _Choice(this.selected, {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: selected ? TrafficRescueApp.primaryPurple : Colors.grey.shade300),
          color: selected
              ? TrafficRescueApp.primaryPurple.withValues(alpha: 0.08)
              : null,
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, color: selected ? TrafficRescueApp.primaryPurple : Colors.black87),
          const SizedBox(width: 8),
          Text(label),
        ]),
      ),
    );
  }
}


