From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-gtk-theme: 17.10.8 -> 17.10.9
Date: Tue, 30 Oct 2018 02:29:13 +0000
Message-ID: <49432.c434149192@nixpkgs.nixlore.dev>
In-Reply-To: <49432@nixpkgs.nixlore.dev>
References: <49432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49432#issuecomment-434149192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49432&attempt_id=e9e70492-0c30-432c-9d6d-992fdcddd4f2)

Attempted: deepin.deepin-gtk-theme

Partial log (click to expand)
```
install flags: SHELL=/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
mkdir -p /nix/store/5w1zbg5hgmmih7s2ik562qmp4fsy0drd-deepin-gtk-theme-17.10.9/share/themes
cp -r deepin /nix/store/5w1zbg5hgmmih7s2ik562qmp4fsy0drd-deepin-gtk-theme-17.10.9/share/themes/
cp -r deepin-dark /nix/store/5w1zbg5hgmmih7s2ik562qmp4fsy0drd-deepin-gtk-theme-17.10.9/share/themes/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5w1zbg5hgmmih7s2ik562qmp4fsy0drd-deepin-gtk-theme-17.10.9
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5w1zbg5hgmmih7s2ik562qmp4fsy0drd-deepin-gtk-theme-17.10.9
checking for references to /build in /nix/store/5w1zbg5hgmmih7s2ik562qmp4fsy0drd-deepin-gtk-theme-17.10.9...
/nix/store/5w1zbg5hgmmih7s2ik562qmp4fsy0drd-deepin-gtk-theme-17.10.9
```
