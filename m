From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 2.39 -> 2.40
Date: Mon, 18 Jun 2018 20:44:53 +0000
Message-ID: <42042.c398189576@nixpkgs.nixlore.dev>
In-Reply-To: <42042@nixpkgs.nixlore.dev>
References: <42042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42042#issuecomment-398189576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42042&attempt_id=40e9d9c7-3d72-48f4-bb68-27aaa15245dd)

Attempted: selendroid

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nm0iwrsfmx8isqqs736jmn7pz10740bs-selendroid-standalone-0.17.0
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nm0iwrsfmx8isqqs736jmn7pz10740bs-selendroid-standalone-0.17.0/bin
patching script interpreter paths in /nix/store/nm0iwrsfmx8isqqs736jmn7pz10740bs-selendroid-standalone-0.17.0
checking for references to /build in /nix/store/nm0iwrsfmx8isqqs736jmn7pz10740bs-selendroid-standalone-0.17.0...
/nix/store/nm0iwrsfmx8isqqs736jmn7pz10740bs-selendroid-standalone-0.17.0
```
