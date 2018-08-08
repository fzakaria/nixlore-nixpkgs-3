From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbredir: 0.7.1 -> 0.8.0
Date: Wed, 08 Aug 2018 21:06:15 +0000
Message-ID: <44670.c411552308@nixpkgs.nixlore.dev>
In-Reply-To: <44670@nixpkgs.nixlore.dev>
References: <44670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44670#issuecomment-411552308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44670&attempt_id=a4b733f9-9fc9-4f43-bb41-2cc0ce5cfd6a)

Attempted: spice-gtk

Partial log (click to expand)
```
gzipping man pages under /nix/store/k62vdkpxqpc2bzq99fwvksnd9mhwawd2-spice-gtk-0.34/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k62vdkpxqpc2bzq99fwvksnd9mhwawd2-spice-gtk-0.34/lib  /nix/store/k62vdkpxqpc2bzq99fwvksnd9mhwawd2-spice-gtk-0.34/bin
patching script interpreter paths in /nix/store/k62vdkpxqpc2bzq99fwvksnd9mhwawd2-spice-gtk-0.34
checking for references to /build in /nix/store/k62vdkpxqpc2bzq99fwvksnd9mhwawd2-spice-gtk-0.34...
shrinking RPATHs of ELF executables and libraries in /nix/store/rrn253avkga90h1k8qabmcryn3sx6xxl-spice-gtk-0.34-dev
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rrn253avkga90h1k8qabmcryn3sx6xxl-spice-gtk-0.34-dev/lib
patching script interpreter paths in /nix/store/rrn253avkga90h1k8qabmcryn3sx6xxl-spice-gtk-0.34-dev
checking for references to /build in /nix/store/rrn253avkga90h1k8qabmcryn3sx6xxl-spice-gtk-0.34-dev...
```
