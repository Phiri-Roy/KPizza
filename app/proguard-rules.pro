# Add project specific ProGuard rules here.
# By default, the flags in this file are appended to flags specified
# in C:\Users\drupp\AppData\Local\Android\Sdk/tools/proguard/proguard-android.txt
# You can edit that file to add flags that are common to all your projects.

# If you are using shrinking, obfuscation, and optimization, you will need to
# add some rules for any code that you access through reflection, such as
# when using GSON to parse JSON. See the GSON ProGuard example at:
# https://github.com/google/gson/blob/master/examples/android-proguard-example/proguard.cfg

# If you're using Retrofit, you might need to add rules like the following:
# -keep class retrofit2.** { *; }
# -keep interface retrofit2.** { *; }

# If you're using Kotlin Coroutines, you might need to add rules like the following:
# -keepnames class kotlinx.coroutines.internal.** { *; }

# Keep all classes in the 'model' package from being obfuscated.
-keep class com.example.kpizza.model.** { *; }
