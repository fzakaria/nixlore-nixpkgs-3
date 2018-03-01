From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnujump: init at 1.0.8
Date: Thu, 01 Mar 2018 13:19:13 +0000
Message-ID: <35494.c369588929@nixpkgs.nixlore.dev>
In-Reply-To: <35494@nixpkgs.nixlore.dev>
References: <35494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35494#issuecomment-369588929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35494&attempt_id=43ff69fc-0cf3-42de-9d0b-c3e6459a3a40)

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-gnujump-1.0.8.drv-0/gnujump-1.0.8'
make[1]: Leaving directory '/tmp/nix-build-gnujump-1.0.8.drv-0/gnujump-1.0.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8214g2j3a227js3iidk6xjvjbgi4n3f8-gnujump-1.0.8
shrinking /nix/store/8214g2j3a227js3iidk6xjvjbgi4n3f8-gnujump-1.0.8/bin/gnujump
gzipping man pages under /nix/store/8214g2j3a227js3iidk6xjvjbgi4n3f8-gnujump-1.0.8/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8214g2j3a227js3iidk6xjvjbgi4n3f8-gnujump-1.0.8/bin 
patching script interpreter paths in /nix/store/8214g2j3a227js3iidk6xjvjbgi4n3f8-gnujump-1.0.8
checking for references to /tmp/nix-build-gnujump-1.0.8.drv-0 in /nix/store/8214g2j3a227js3iidk6xjvjbgi4n3f8-gnujump-1.0.8...
```
