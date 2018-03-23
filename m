From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm_gtk_greeter: 2.0.4 -> 2.0.5
Date: Fri, 23 Mar 2018 00:49:03 +0000
Message-ID: <37671.c375503931@nixpkgs.nixlore.dev>
In-Reply-To: <37671@nixpkgs.nixlore.dev>
References: <37671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37671#issuecomment-375503931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37671&attempt_id=03e73e70-b7ab-4e1c-ac5b-3cee6e244b9c)

Attempted: lightdm_gtk_greeter

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wjv6gfcrlr6x6m4fwq1634h8ijhilh2h-lightdm-gtk-greeter-2.0.5
shrinking /nix/store/wjv6gfcrlr6x6m4fwq1634h8ijhilh2h-lightdm-gtk-greeter-2.0.5/sbin/.lightdm-gtk-greeter-wrapped
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wjv6gfcrlr6x6m4fwq1634h8ijhilh2h-lightdm-gtk-greeter-2.0.5/sbin
patching script interpreter paths in /nix/store/wjv6gfcrlr6x6m4fwq1634h8ijhilh2h-lightdm-gtk-greeter-2.0.5
checking for references to /build in /nix/store/wjv6gfcrlr6x6m4fwq1634h8ijhilh2h-lightdm-gtk-greeter-2.0.5...
moving /nix/store/wjv6gfcrlr6x6m4fwq1634h8ijhilh2h-lightdm-gtk-greeter-2.0.5/sbin/* to /nix/store/wjv6gfcrlr6x6m4fwq1634h8ijhilh2h-lightdm-gtk-greeter-2.0.5/bin
/nix/store/wjv6gfcrlr6x6m4fwq1634h8ijhilh2h-lightdm-gtk-greeter-2.0.5
```
