From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: Fix darwin build
Date: Tue, 11 Sep 2018 22:59:47 +0000
Message-ID: <46551.c420454363@nixpkgs.nixlore.dev>
In-Reply-To: <46551@nixpkgs.nixlore.dev>
References: <46551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46551#issuecomment-420454363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46551&attempt_id=7e488c3a-d1c3-4b08-80ae-4cdc9ca7c3d2)

Attempted: scs

Partial log (click to expand)
```
installing
post-installation fixup
/nix/store/pinr8gpfi6sjzk0g8ms23ildh7hbhd4n-scs-2.0.2
shrinking RPATHs of ELF executables and libraries in /nix/store/pinr8gpfi6sjzk0g8ms23ildh7hbhd4n-scs-2.0.2
shrinking /nix/store/pinr8gpfi6sjzk0g8ms23ildh7hbhd4n-scs-2.0.2/lib/libscsdir.so
shrinking /nix/store/pinr8gpfi6sjzk0g8ms23ildh7hbhd4n-scs-2.0.2/lib/libscsindir.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pinr8gpfi6sjzk0g8ms23ildh7hbhd4n-scs-2.0.2/lib
patching script interpreter paths in /nix/store/pinr8gpfi6sjzk0g8ms23ildh7hbhd4n-scs-2.0.2
checking for references to /build in /nix/store/pinr8gpfi6sjzk0g8ms23ildh7hbhd4n-scs-2.0.2...
```
