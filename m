From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-qt: init at 0.1.20170824
Date: Wed, 07 Mar 2018 12:55:52 +0000
Message-ID: <36320.c371129746@nixpkgs.nixlore.dev>
In-Reply-To: <36320@nixpkgs.nixlore.dev>
References: <36320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36320#issuecomment-371129746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36320&attempt_id=304b854d-193c-4800-9da0-d4c75a2c1284)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ndllpkksvn4xb5z3kgy4skbh7q94q8hn-gsettings-qt-0.1.20170824
shrinking /nix/store/ndllpkksvn4xb5z3kgy4skbh7q94q8hn-gsettings-qt-0.1.20170824/lib/qt-5.10/qml/GSettings.1.0/libGSettingsQmlPlugin.so
shrinking /nix/store/ndllpkksvn4xb5z3kgy4skbh7q94q8hn-gsettings-qt-0.1.20170824/lib/libgsettings-qt.so.1.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ndllpkksvn4xb5z3kgy4skbh7q94q8hn-gsettings-qt-0.1.20170824/lib 
patching script interpreter paths in /nix/store/ndllpkksvn4xb5z3kgy4skbh7q94q8hn-gsettings-qt-0.1.20170824
checking for references to /tmp/nix-build-gsettings-qt-0.1.20170824.drv-0 in /nix/store/ndllpkksvn4xb5z3kgy4skbh7q94q8hn-gsettings-qt-0.1.20170824...
postPatchMkspecs
/nix/store/ndllpkksvn4xb5z3kgy4skbh7q94q8hn-gsettings-qt-0.1.20170824
```
