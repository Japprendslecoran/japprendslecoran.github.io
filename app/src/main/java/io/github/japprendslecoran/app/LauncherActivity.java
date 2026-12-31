package io.github.japprendslecoran.app;

import android.content.pm.PackageManager;

import com.google.androidbrowserhelper.trusted.TwaLauncher;

/**
 * Ouvre le site en plein écran. Chrome est choisi quand il est installé, même si un autre
 * navigateur est celui par défaut : la correction vocale ne marche pas dans Brave, par exemple.
 */
public class LauncherActivity extends com.google.androidbrowserhelper.trusted.LauncherActivity {
    private static final String CHROME = "com.android.chrome";

    @Override
    protected TwaLauncher createTwaLauncher() {
        return isChromeReady() ? new TwaLauncher(this, CHROME) : super.createTwaLauncher();
    }

    private boolean isChromeReady() {
        try {
            return getPackageManager().getApplicationInfo(CHROME, 0).enabled;
        } catch (PackageManager.NameNotFoundException e) {
            return false;
        }
    }
}
