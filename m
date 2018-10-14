From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigal: 1.4.0 -> 1.4.1
Date: Sun, 14 Oct 2018 03:01:34 +0000
Message-ID: <48369.c429592436@nixpkgs.nixlore.dev>
In-Reply-To: <48369@nixpkgs.nixlore.dev>
References: <48369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48369#issuecomment-429592436
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48369&attempt_id=13a34237-614b-4ef3-8e6b-c161f2f29fa2)

Attempted: sigal

Partial log (click to expand)
```
/build/sigal-1.4.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zh5fkw4w6cpc1ln0imc4cgb5s1zlwjsa-sigal-1.4.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zh5fkw4w6cpc1ln0imc4cgb5s1zlwjsa-sigal-1.4.1/lib  /nix/store/zh5fkw4w6cpc1ln0imc4cgb5s1zlwjsa-sigal-1.4.1/bin
patching script interpreter paths in /nix/store/zh5fkw4w6cpc1ln0imc4cgb5s1zlwjsa-sigal-1.4.1
checking for references to /build in /nix/store/zh5fkw4w6cpc1ln0imc4cgb5s1zlwjsa-sigal-1.4.1...
wrapping `/nix/store/zh5fkw4w6cpc1ln0imc4cgb5s1zlwjsa-sigal-1.4.1/bin/sigal'...
pytestcachePhase
/nix/store/zh5fkw4w6cpc1ln0imc4cgb5s1zlwjsa-sigal-1.4.1
```
