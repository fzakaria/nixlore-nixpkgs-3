From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnujump: init at 1.0.8
Date: Fri, 02 Mar 2018 13:51:41 +0000
Message-ID: <35494.c369925902@nixpkgs.nixlore.dev>
In-Reply-To: <35494@nixpkgs.nixlore.dev>
References: <35494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35494#issuecomment-369925902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35494&attempt_id=24d9f221-a904-4fa6-8d48-fc5707654540)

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
