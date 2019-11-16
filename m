From: "bani" <bani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android emulator crashes when launched from Android Studio FHS environment
Date: Sat, 16 Nov 2019 21:16:06 +0000
Message-ID: <70844.c554675096@nixpkgs.nixlore.dev>
In-Reply-To: <70844@nixpkgs.nixlore.dev>
References: <70844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70844#issuecomment-554675096
X-GitHub-Login: bani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos thanks, understood. Now I don't think it's related to the original issue and PR, and I don't even know if it's related to this project. Sorry! I don't have nix installed. It was the same message as @maxbernyk-vibrato, and it only happens the first time I try to interact with one of the buttons on the side of the emulator. It isn't preventing things from working overall.

For reference, I'm using Intel and this is the log:

```
3:47 PM	Install successfully finished in 1 s 90 ms.: App restart successful without requiring a re-install.
3:48 PM	Emulator: Qt WebEngine ICU data not found at /usr/local/google/home/joshuaduong/qt-build-5.12.1/install-linux-x86_64/resources. Trying parent directory...
3:48 PM	Emulator: Qt WebEngine ICU data not found at /usr/local/google/home/joshuaduong/qt-build-5.12.1/install-linux-x86_64. Trying application directory...
3:48 PM	Emulator: Installed Qt WebEngine locales directory not found at location /usr/local/google/home/joshuaduong/qt-build-5.12.1/install-linux-x86_64/translations/qtwebengine_locales. Trying application directory...
3:48 PM	Emulator: Qt WebEngine locales directory not found at location /home/bani/code/android/sdk/emulator/lib64/qt/libexec/qtwebengine_locales. Trying fallback directory... Translations MAY NOT not be correct.
3:48 PM	Emulator: Path override failed for key ui::DIR_LOCALES and path '/home/bani/.QtWebEngineProcess'
3:48 PM	Emulator: Qt WebEngine resources not found at /usr/local/google/home/joshuaduong/qt-build-5.12.1/install-linux-x86_64/resources. Trying parent directory...
3:48 PM	Emulator: Qt WebEngine resources not found at /usr/local/google/home/joshuaduong/qt-build-5.12.1/install-linux-x86_64. Trying application directory...
3:48 PM	Emulator: [1116/154817.661886:WARNING:resource_bundle_qt.cpp(116)] locale_file_path.empty() for locale
```
