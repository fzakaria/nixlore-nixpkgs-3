From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falkon: enable qtwayland
Date: Sat, 10 Nov 2018 05:47:22 +0000
Message-ID: <49806.c437560637@nixpkgs.nixlore.dev>
In-Reply-To: <49806@nixpkgs.nixlore.dev>
References: <49806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49806#issuecomment-437560637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49806&attempt_id=2818ad82-889d-4e7c-af07-9b0c722ba81c)

Attempted: falkon

Partial log (click to expand)
```
shrinking /nix/store/086ddlblh7b05mfxvprv9b2ss29ycgln-falkon-3.0.1/lib/qt-5.11/plugins/falkon/StatusBarIcons.so
shrinking /nix/store/086ddlblh7b05mfxvprv9b2ss29ycgln-falkon-3.0.1/lib/qt-5.11/plugins/falkon/AutoScroll.so
shrinking /nix/store/086ddlblh7b05mfxvprv9b2ss29ycgln-falkon-3.0.1/lib/qt-5.11/plugins/falkon/TabManager.so
shrinking /nix/store/086ddlblh7b05mfxvprv9b2ss29ycgln-falkon-3.0.1/lib/qt-5.11/plugins/falkon/KWalletPasswords.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/086ddlblh7b05mfxvprv9b2ss29ycgln-falkon-3.0.1/lib  /nix/store/086ddlblh7b05mfxvprv9b2ss29ycgln-falkon-3.0.1/bin
patching script interpreter paths in /nix/store/086ddlblh7b05mfxvprv9b2ss29ycgln-falkon-3.0.1
checking for references to /build in /nix/store/086ddlblh7b05mfxvprv9b2ss29ycgln-falkon-3.0.1...
postPatchMkspecs
postPatchMkspecs
```
