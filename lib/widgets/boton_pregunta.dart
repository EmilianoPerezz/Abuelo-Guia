import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';

class BotonPregunta extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;

  const BotonPregunta({
    super.key,
    required this.texto,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: AppColors.texto,
          minimumSize: const Size.fromHeight(72),
          padding: const EdgeInsets.all(16),
          textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          side: const BorderSide(color: AppColors.primario, width: 3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(texto, textAlign: TextAlign.center),
      ),
    );
  }
}
