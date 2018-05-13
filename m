From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-gtk-config: Set path for GSettings schemas
Date: Sun, 13 May 2018 16:11:18 +0000
Message-ID: <40447.c388637904@nixpkgs.nixlore.dev>
In-Reply-To: <40447@nixpkgs.nixlore.dev>
References: <40447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40447#issuecomment-388637904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40447&attempt_id=deff252e-123f-48aa-b275-0b46b56d04e3)

Attempted: kde-gtk-config

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wnrm86r1pf40vi630xhnnnazlpv7ifs0-kde-gtk-config-5.12.2
shrinking /nix/store/wnrm86r1pf40vi630xhnnnazlpv7ifs0-kde-gtk-config-5.12.2/lib/libexec/reload_gtk_apps
shrinking /nix/store/wnrm86r1pf40vi630xhnnnazlpv7ifs0-kde-gtk-config-5.12.2/lib/libexec/gtk3_preview
shrinking /nix/store/wnrm86r1pf40vi630xhnnnazlpv7ifs0-kde-gtk-config-5.12.2/lib/libexec/gtk_preview
shrinking /nix/store/wnrm86r1pf40vi630xhnnnazlpv7ifs0-kde-gtk-config-5.12.2/lib/qt-5.10/plugins/kcm_kdegtkconfig.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wnrm86r1pf40vi630xhnnnazlpv7ifs0-kde-gtk-config-5.12.2/lib
patching script interpreter paths in /nix/store/wnrm86r1pf40vi630xhnnnazlpv7ifs0-kde-gtk-config-5.12.2
checking for references to /build in /nix/store/wnrm86r1pf40vi630xhnnnazlpv7ifs0-kde-gtk-config-5.12.2...
postPatchMkspecs
```
