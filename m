From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: 3.1.0->3.1.2
Date: Sat, 29 Sep 2018 12:15:00 +0000
Message-ID: <46007.c425640439@nixpkgs.nixlore.dev>
In-Reply-To: <46007@nixpkgs.nixlore.dev>
References: <46007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46007#issuecomment-425640439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46007&attempt_id=6c88b2d5-fefc-41de-ad29-9b5dbae02ff6)

Attempted: openmpi

Partial log (click to expand)
```
shrinking /nix/store/3771fcmyj0fj4jn4zndxmyrkm8sjprl5-openmpi-3.1.2/lib/libompitrace.so.40.10.0
shrinking /nix/store/3771fcmyj0fj4jn4zndxmyrkm8sjprl5-openmpi-3.1.2/lib/libmpi_usempif08.so.40.10.1
shrinking /nix/store/3771fcmyj0fj4jn4zndxmyrkm8sjprl5-openmpi-3.1.2/lib/libmpi_usempi_ignore_tkr.so.40.10.1
shrinking /nix/store/3771fcmyj0fj4jn4zndxmyrkm8sjprl5-openmpi-3.1.2/lib/openmpi/libompi_dbg_msgq.so
gzipping man pages under /nix/store/3771fcmyj0fj4jn4zndxmyrkm8sjprl5-openmpi-3.1.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3771fcmyj0fj4jn4zndxmyrkm8sjprl5-openmpi-3.1.2/lib  /nix/store/3771fcmyj0fj4jn4zndxmyrkm8sjprl5-openmpi-3.1.2/bin
patching script interpreter paths in /nix/store/3771fcmyj0fj4jn4zndxmyrkm8sjprl5-openmpi-3.1.2
checking for references to /build in /nix/store/3771fcmyj0fj4jn4zndxmyrkm8sjprl5-openmpi-3.1.2...
/nix/store/3771fcmyj0fj4jn4zndxmyrkm8sjprl5-openmpi-3.1.2
```
