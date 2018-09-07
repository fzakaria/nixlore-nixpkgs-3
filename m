From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] japa: 0.8.4 -> 0.9.2
Date: Fri, 07 Sep 2018 03:02:58 +0000
Message-ID: <46266.c419307001@nixpkgs.nixlore.dev>
In-Reply-To: <46266@nixpkgs.nixlore.dev>
References: <46266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46266#issuecomment-419307001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46266&attempt_id=2b1e2570-696b-4ad3-a1e7-530670f544b9)

Attempted: japa

Partial log (click to expand)
```
install -d /nix/store/mzwq2kzca3c950zdx3c2x42x83nf77c0-japa-0.9.2/bin
install -m 755 japa /nix/store/mzwq2kzca3c950zdx3c2x42x83nf77c0-japa-0.9.2/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mzwq2kzca3c950zdx3c2x42x83nf77c0-japa-0.9.2
shrinking /nix/store/mzwq2kzca3c950zdx3c2x42x83nf77c0-japa-0.9.2/bin/japa
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mzwq2kzca3c950zdx3c2x42x83nf77c0-japa-0.9.2/bin
patching script interpreter paths in /nix/store/mzwq2kzca3c950zdx3c2x42x83nf77c0-japa-0.9.2
checking for references to /build in /nix/store/mzwq2kzca3c950zdx3c2x42x83nf77c0-japa-0.9.2...
/nix/store/mzwq2kzca3c950zdx3c2x42x83nf77c0-japa-0.9.2
```
