import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Complete Form Example',
      // **🔥 التعديل لحل مشكلة اتجاه النص RTL لدعم اللغة العربية**
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl, // تحديد اتجاه النص من اليمين لليسار
          child: child!,
        );
      },
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: false,
      ),
      home: const CompleteForm(),
    );
  }
}

// الأداة الرئيسية القابلة للحالة (StatefulWidget)
class CompleteForm extends StatefulWidget {
  const CompleteForm({super.key});

  @override
  State<CompleteForm> createState() => _CompleteFormState();
}

class _CompleteFormState extends State<CompleteForm> {
  // ⚙️ تهيئة متغيرات الحالة
  double _satisfactionRating = 3.0;
  double _progressLevel = 50.0;
  double _budgetRange = 50.0;
  bool _isSubscribed = true;
  bool _agreedToTerms = false;
  String? _selectedGender;
  String? _selectedCountry;

  // **********************************************
  // دوال مساعدة (Helper Functions)
  // **********************************************

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 15.0, bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: TextField(
        // **🔥 الحل: تحديد لون النص المُدخل لضمان ظهوره (الأسود)**
        style: const TextStyle(color: Colors.black), 
        obscureText: isPassword,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.grey), // لون تسمية الحقل
          hintText: hint,
          // **🔥 الحل: تحديد لون نص التلميح لضمان ظهوره**
          hintStyle: const TextStyle(color: Colors.grey), 
          prefixIcon: Icon(icon, color: Colors.grey[700]),
          border: const OutlineInputBorder(),
          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 10),
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required IconData icon,
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: DropdownButtonFormField<String>(
        // **🔥 الحل: تحديد لون القيمة المختارة في حقل الـ Dropdown**
        style: const TextStyle(color: Colors.black), 
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.grey[700]),
          border: const OutlineInputBorder(),
          contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
        ),
        // **🔥 الحل: تحديد لون نص التلميح**
        hint: Text(hint, style: const TextStyle(color: Colors.grey)), 
        value: value,
        isExpanded: true,
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            // **🔥 الحل: تحديد لون عناصر القائمة لضمان رؤيتها**
            child: Text(item, style: const TextStyle(color: Colors.black)),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildDateTimeButton({required IconData icon, required String label}) {
    return OutlinedButton.icon(
      icon: Icon(icon),
      label: Text(label),
      onPressed: () {
        // يمكنك هنا فتح منتقي التاريخ/الوقت
        print('Selected $label');
      },
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 18),
      ),
    );
  }

  Widget _buildSliderSection({
    required String title,
    required double min,
    required double max,
    required int divisions,
    required double value,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          // **🔥 الحل: التأكد من لون نص العنوان فوق المنزلق**
          child: Text(title, style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.black87)), 
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: divisions,
          label: value.toStringAsFixed(value.round() == value ? 0 : 1),
          onChanged: onChanged,
        ),
      ],
    );
  }

  // **********************************************
  // دالة البناء الرئيسية (build)
  // **********************************************

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // **🔥 الحل: تحديد لون نص العنوان لضمان ظهوره على الخلفية الفاتحة**
        title: const Text('Complete Form Example', style: TextStyle(color: Colors.black)), 
        backgroundColor: const Color.fromARGB(255, 123, 234, 12),
        iconTheme: const IconThemeData(color: Colors.black), // لون أيقونات شريط التطبيق
      ),
      // يتم وضع كل محتوى النموذج داخل ListViesgt w لجعله قابلاً للتمرير
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: <Widget>[
          // الجزء العلوي من النموذج - حقل إدخال نص علوي
          const Padding(
            padding: EdgeInsets.only(bottom: 15.0),
            child: TextField(
              // **🔥 الحل: تحديد لون النص المكتوب**
              style: TextStyle(color: Colors.black), 
              decoration: InputDecoration(
                hintText: 'Enter a title for the form...',
                // **🔥 الحل: تحديد لون نص التلميح**
                hintStyle: TextStyle(color: Colors.grey), 
                border: OutlineInputBorder(),
              ),
            ),
          ),

          // ==============================================
          // 1. قسم المعلومات الشخصية
          // ==============================================
          _buildSectionTitle('Personal Information'),
          
          _buildTextField(
            label: 'Full Name *',
            hint: 'Please enter your name',
            icon: Icons.person,
          ),
          _buildTextField(
            label: 'Email Address *',
            hint: 'Please enter your email',
            icon: Icons.email,
          ),
          _buildTextField(
            label: 'Password *',
            hint: 'Please enter a password',
            icon: Icons.lock,
            isPassword: true,
          ),
          _buildTextField(
            label: 'Phone Number',
            hint: 'Please enter your number',
            icon: Icons.phone,
            keyboardType: TextInputType.phone,
          ),
          _buildTextField(
            label: 'Age',
            hint: 'Please enter your age',
            icon: Icons.cake,
            keyboardType: TextInputType.number,
          ),

          // ==============================================
          // 2. قسم التركيبة السكانية
          // ==============================================
          _buildSectionTitle('Demographics'),

          _buildDropdownField(
            icon: Icons.person,
            hint: 'Select your gender',
            value: _selectedGender,
            items: const ['Male', 'Female', 'Other'],
            onChanged: (String? newValue) {
              setState(() {
                _selectedGender = newValue;
              });
            },
          ),

          _buildDropdownField(
            icon: Icons.location_on,
            hint: 'Select your country',
            value: _selectedCountry,
            items: const ['USA', 'Canada', 'Yemen', 'Saudi Arabia', 'Egypt'],
            onChanged: (String? newValue) {
              setState(() {
                _selectedCountry = newValue;
              });
            },
          ),

          _buildSectionTitle('Date & Time'),

          Row(
            children: <Widget>[
              Expanded(
                child: _buildDateTimeButton(icon: Icons.calendar_today, label: 'Birth Date'),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildDateTimeButton(icon: Icons.access_time, label: 'Preferred Time'),
              ),
            ],
          ),
          
          // ==============================================
          // 3. قسم التقييمات والتفضيلات
          // ==============================================
          _buildSectionTitle('Ratings & Preferences'),

          _buildSliderSection(
            title: 'Satisfaction Rating: ${_satisfactionRating.toStringAsFixed(1)}',
            min: 1.0,
            max: 5.0,
            divisions: 4,
            value: _satisfactionRating,
            onChanged: (double newValue) {
              setState(() {
                _satisfactionRating = newValue;
              });
            },
          ),

          _buildSliderSection(
            title: 'Progress Level: ${_progressLevel.toStringAsFixed(0)}%',
            min: 0.0,
            max: 100.0,
            divisions: 20,
            value: _progressLevel,
            onChanged: (double newValue) {
              setState(() {
                _progressLevel = newValue;
              });
            },
          ),

          _buildSliderSection(
            title: 'Budget Range: \$${_budgetRange.toStringAsFixed(0)}',
            min: 20.0,
            max: 80.0,
            divisions: 60,
            value: _budgetRange,
            onChanged: (double newValue) {
              setState(() {
                _budgetRange = newValue;
              });
            },
          ),

          _buildSectionTitle('Preferences'),

          // الاشتراك في النشرة الإخبارية
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.notifications, color: Colors.blue),
            title: const Text('Subscribe to Newsletter', style: TextStyle(color: Colors.black87)), // لون النص
            subtitle: const Text('Receive updates and promotions', style: TextStyle(color: Colors.grey)), // لون النص
            trailing: Switch(
              value: _isSubscribed,
              onChanged: (bool newValue) {
                setState(() {
                  _isSubscribed = newValue;
                });
              },
            ),
          ),

          // الموافقة على الشروط والأحكام
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Checkbox(
              value: _agreedToTerms,
              onChanged: (bool? newValue) {
                setState(() {
                  _agreedToTerms = newValue ?? false;
                });
              },
            ),
            title: const Text('I agree to the Terms and Conditions', style: TextStyle(color: Colors.black87)), // لون النص
            subtitle: const Text('You must agree to proceed', style: TextStyle(color: Colors.grey)), // لون النص
          ),
          const SizedBox(height: 20),

          // ==============================================
          // 4. أزرار الإرسال
          // ==============================================
          ElevatedButton(
            onPressed: _agreedToTerms
                ? () {
                    // رسالة تأكيد بسيطة
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Form Submitted Successfully!')),
                    );
                  }
                : null, // تعطيل الزر إذا لم تتم الموافقة
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text('Submit Form', style: TextStyle(fontSize: 18)),
          ),
          const SizedBox(height: 10),

          TextButton(
            onPressed: () {
              // إعادة تعيين الحالة (المتغيرات)
              setState(() {
                _satisfactionRating = 3.0;
                _progressLevel = 50.0;
                _budgetRange = 50.0;
                _isSubscribed = true;
                _agreedToTerms = false;
                _selectedGender = null;
                _selectedCountry = null;
              });
            },
            child: const Text('Reset Form'),
          ),

          const SizedBox(height: 50),
        ],
      ),
    );
  }
}