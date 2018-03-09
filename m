From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexcurse: fix build with gcc7
Date: Fri, 09 Mar 2018 16:38:38 +0000
Message-ID: <36663.c371866363@nixpkgs.nixlore.dev>
In-Reply-To: <36663@nixpkgs.nixlore.dev>
References: <36663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36663#issuecomment-371866363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36663&attempt_id=f03fc283-01c5-46c5-8954-6ee5e05c5d2a)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-hexcurse-1.60.0.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y3856kl025m5kaxn3amnh83a0kjvm03m-hexcurse-1.60.0
shrinking /nix/store/y3856kl025m5kaxn3amnh83a0kjvm03m-hexcurse-1.60.0/bin/hexcurse
gzipping man pages under /nix/store/y3856kl025m5kaxn3amnh83a0kjvm03m-hexcurse-1.60.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y3856kl025m5kaxn3amnh83a0kjvm03m-hexcurse-1.60.0/bin 
patching script interpreter paths in /nix/store/y3856kl025m5kaxn3amnh83a0kjvm03m-hexcurse-1.60.0
checking for references to /tmp/nix-build-hexcurse-1.60.0.drv-0 in /nix/store/y3856kl025m5kaxn3amnh83a0kjvm03m-hexcurse-1.60.0...
/nix/store/y3856kl025m5kaxn3amnh83a0kjvm03m-hexcurse-1.60.0
```
