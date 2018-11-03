From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yices: 2.6.0 -> 2.6.1
Date: Sat, 03 Nov 2018 11:06:27 +0000
Message-ID: <49660.c435579284@nixpkgs.nixlore.dev>
In-Reply-To: <49660@nixpkgs.nixlore.dev>
References: <49660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49660#issuecomment-435579284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49660&attempt_id=c5f692e9-9324-49cd-89d9-abb7fcbb0f7f)

Attempted: yices

Partial log (click to expand)
```
shrinking /nix/store/s384idg468fg44rr5jmb5nd0k269qga7-yices-2.6.1/bin/yices-smt
shrinking /nix/store/s384idg468fg44rr5jmb5nd0k269qga7-yices-2.6.1/bin/yices-sat
shrinking /nix/store/s384idg468fg44rr5jmb5nd0k269qga7-yices-2.6.1/bin/yices
shrinking /nix/store/s384idg468fg44rr5jmb5nd0k269qga7-yices-2.6.1/bin/yices-smt2
shrinking /nix/store/s384idg468fg44rr5jmb5nd0k269qga7-yices-2.6.1/lib/libyices.so.2.6.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s384idg468fg44rr5jmb5nd0k269qga7-yices-2.6.1/lib  /nix/store/s384idg468fg44rr5jmb5nd0k269qga7-yices-2.6.1/bin
patching script interpreter paths in /nix/store/s384idg468fg44rr5jmb5nd0k269qga7-yices-2.6.1
checking for references to /build in /nix/store/s384idg468fg44rr5jmb5nd0k269qga7-yices-2.6.1...
/nix/store/s384idg468fg44rr5jmb5nd0k269qga7-yices-2.6.1
```
