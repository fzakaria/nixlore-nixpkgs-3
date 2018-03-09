From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneko: 1.2.5 -> 2.0b
Date: Fri, 09 Mar 2018 12:23:28 +0000
Message-ID: <36633.c371798612@nixpkgs.nixlore.dev>
In-Reply-To: <36633@nixpkgs.nixlore.dev>
References: <36633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36633#issuecomment-371798612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36633&attempt_id=b5186098-c921-4c57-a806-98f83aa16675)

Partial log (click to expand)
```
install.man in . done
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pilvgigv4bhwcn6viy3cl9w6gl8kmcsy-oneko-2.0b
shrinking /nix/store/pilvgigv4bhwcn6viy3cl9w6gl8kmcsy-oneko-2.0b/bin/oneko
gzipping man pages under /nix/store/pilvgigv4bhwcn6viy3cl9w6gl8kmcsy-oneko-2.0b/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pilvgigv4bhwcn6viy3cl9w6gl8kmcsy-oneko-2.0b/bin 
patching script interpreter paths in /nix/store/pilvgigv4bhwcn6viy3cl9w6gl8kmcsy-oneko-2.0b
checking for references to /tmp/nix-build-oneko-2.0b.drv-0 in /nix/store/pilvgigv4bhwcn6viy3cl9w6gl8kmcsy-oneko-2.0b...
/nix/store/pilvgigv4bhwcn6viy3cl9w6gl8kmcsy-oneko-2.0b
```
