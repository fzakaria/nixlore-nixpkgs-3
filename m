From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bump version librepcb-unstable: 2018-06-28 -> 2018-10-31
Date: Sat, 03 Nov 2018 13:05:33 +0000
Message-ID: <49559.c435586488@nixpkgs.nixlore.dev>
In-Reply-To: <49559@nixpkgs.nixlore.dev>
References: <49559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49559#issuecomment-435586488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49559&attempt_id=3f9a11ab-9248-4a19-94a1-f9985f2bea91)

Attempted: librepcb

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qmg4djqxlj55jp38fxsjm69i18cbmybp-librepcb-20181031
shrinking /nix/store/qmg4djqxlj55jp38fxsjm69i18cbmybp-librepcb-20181031/bin/librepcb-cli
shrinking /nix/store/qmg4djqxlj55jp38fxsjm69i18cbmybp-librepcb-20181031/bin/librepcb
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qmg4djqxlj55jp38fxsjm69i18cbmybp-librepcb-20181031/bin
patching script interpreter paths in /nix/store/qmg4djqxlj55jp38fxsjm69i18cbmybp-librepcb-20181031
checking for references to /build in /nix/store/qmg4djqxlj55jp38fxsjm69i18cbmybp-librepcb-20181031...
postPatchMkspecs
postPatchMkspecs
/nix/store/qmg4djqxlj55jp38fxsjm69i18cbmybp-librepcb-20181031
```
