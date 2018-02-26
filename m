From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleet: 0.11.8 -> 1.0.0
Date: Mon, 26 Feb 2018 09:45:50 +0000
Message-ID: <35646.c368444405@nixpkgs.nixlore.dev>
In-Reply-To: <35646@nixpkgs.nixlore.dev>
References: <35646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35646#issuecomment-368444405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35646&attempt_id=b773f154-f102-4c4e-98ca-80ac18bb2088)

Partial log (click to expand)
```
cannot find section .dynamic
shrinking /nix/store/608n659blbbpf836scf4lnjdx1q25gra-fleet-1.0.0/bin/fleetd
cannot find section .dynamic
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/608n659blbbpf836scf4lnjdx1q25gra-fleet-1.0.0/bin 
patching script interpreter paths in /nix/store/608n659blbbpf836scf4lnjdx1q25gra-fleet-1.0.0
checking for references to /tmp/nix-build-fleet-1.0.0.drv-0 in /nix/store/608n659blbbpf836scf4lnjdx1q25gra-fleet-1.0.0...
cannot find section .dynamic
cannot find section .dynamic
/nix/store/608n659blbbpf836scf4lnjdx1q25gra-fleet-1.0.0
```
