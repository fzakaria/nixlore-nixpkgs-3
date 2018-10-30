From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-gtk-theme: 17.10.8 -> 17.10.9
Date: Tue, 30 Oct 2018 02:29:10 +0000
Message-ID: <49432.c434149185@nixpkgs.nixlore.dev>
In-Reply-To: <49432@nixpkgs.nixlore.dev>
References: <49432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49432#issuecomment-434149185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49432&attempt_id=feab1c7f-8eb2-4c04-b425-cad9ab30fb45)

Attempted: deepin.deepin-gtk-theme

Partial log (click to expand)
```
install flags: SHELL=/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
mkdir -p /nix/store/j3570w7bfwpgwqvfcl0p1a62mmyms6lb-deepin-gtk-theme-17.10.9/share/themes
cp -r deepin /nix/store/j3570w7bfwpgwqvfcl0p1a62mmyms6lb-deepin-gtk-theme-17.10.9/share/themes/
cp -r deepin-dark /nix/store/j3570w7bfwpgwqvfcl0p1a62mmyms6lb-deepin-gtk-theme-17.10.9/share/themes/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j3570w7bfwpgwqvfcl0p1a62mmyms6lb-deepin-gtk-theme-17.10.9
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/j3570w7bfwpgwqvfcl0p1a62mmyms6lb-deepin-gtk-theme-17.10.9
checking for references to /build in /nix/store/j3570w7bfwpgwqvfcl0p1a62mmyms6lb-deepin-gtk-theme-17.10.9...
/nix/store/j3570w7bfwpgwqvfcl0p1a62mmyms6lb-deepin-gtk-theme-17.10.9
```
