From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5.systemsettings can't load: kcm_splashscreen, kcm_desktoptheme, kcm_lookandfeel
Date: Tue, 13 Mar 2018 11:57:43 +0000
Message-ID: <27050.c372640893@nixpkgs.nixlore.dev>
In-Reply-To: <27050@nixpkgs.nixlore.dev>
References: <27050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27050#issuecomment-372640893
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explicitly adding "libsForQt5.phonon-backend-gstreamer" and "libsForQt5.phonon" brings nothing.

When switching to empty tab of Phonon backend, I get this in terminal:
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded  
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded  
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded  
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded  
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded  
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded  
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded  
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded  
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded  
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded  
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded  
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded  
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded  
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded  
"/home/userp/.config/kde.org/libphonon.conf"
libpaths ("/home/userp/lib/qt-5.9/plugins", "/run/wrappers/lib/qt-5.9/plugins", "/etc/per-user-pkgs/userp/lib/qt-5.9/plugins", "/home/userp/.nix-profile/lib/qt-5.9/plugins", "/nix/var/nix/profiles/default/lib/qt-5.9/plugins", "/run/current-system/sw/lib/qt-5.9/plugins", "/nix/store/ysch0j7fl06vir5a012nn92bav1qngdk-system-path/lib/kde4/plugins", "/nix/store/vg6g37dibbsgkhi1h1mxafmr2bj9skvj-systemsettings-5.10.5-bin/bin")
void BackendSelection::load() "/home/userp/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/run/wrappers/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist
void BackendSelection::load() "/etc/per-user-pkgs/userp/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist  
void BackendSelection::load() "/home/userp/.nix-profile/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist  
void BackendSelection::load() "/nix/var/nix/profiles/default/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist  
void BackendSelection::load() "/run/current-system/sw/lib/qt-5.9/plugins/phonon4qt5_backend" does not exist  
void BackendSelection::load() "/nix/store/ysch0j7fl06vir5a012nn92bav1qngdk-system-path/lib/kde4/plugins/phonon4qt5_backend" does not exist  
void BackendSelection::load() "/nix/store/vg6g37dibbsgkhi1h1mxafmr2bj9skvj-systemsettings-5.10.5-bin/bin/phonon4qt5_backend" does not exist
