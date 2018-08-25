From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome cleanup
Date: Sat, 25 Aug 2018 16:15:43 +0000
Message-ID: <45627.c415979877@nixpkgs.nixlore.dev>
In-Reply-To: <45627@nixpkgs.nixlore.dev>
References: <45627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45627#issuecomment-415979877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45627&attempt_id=e4e58997-74ee-4f73-adb9-65a59536363f)

Attempted: gnome3.gnome-desktop, gnome3.gnome-keyring, modemmanager, pan, xfce.xfce4-settings

Partial log (click to expand)
```
gzipping man pages under /nix/store/p2sa2hlwf2kdlb5x1w1vfwaf9hhs4241-pan-0.145/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p2sa2hlwf2kdlb5x1w1vfwaf9hhs4241-pan-0.145/bin
patching script interpreter paths in /nix/store/p2sa2hlwf2kdlb5x1w1vfwaf9hhs4241-pan-0.145
checking for references to /build in /nix/store/p2sa2hlwf2kdlb5x1w1vfwaf9hhs4241-pan-0.145...
/nix/store/sd9l3dgzv1i7czymjyfiqilxq4g267y6-gnome-desktop-3.28.2
/nix/store/wj4pc49p87i7f3liqp1sp6m6khf5ijd9-gnome-keyring-3.28.2
/nix/store/s1n3pmdjnwjz2xxxf25v9pvhgl5062c1-modem-manager-1.7.990
/nix/store/p2sa2hlwf2kdlb5x1w1vfwaf9hhs4241-pan-0.145
/nix/store/b10bcrxnhazgxhc5viyw3qk2jnjxjr58-xfce4-settings-4.12.1
```
