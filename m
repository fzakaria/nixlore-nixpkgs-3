From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.3.0 -> 0.3.1
Date: Fri, 13 Apr 2018 14:12:45 +0000
Message-ID: <38902.c381148203@nixpkgs.nixlore.dev>
In-Reply-To: <38902@nixpkgs.nixlore.dev>
References: <38902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38902#issuecomment-381148203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38902&attempt_id=465d2bdd-17a5-415b-acd7-9000f7f83b57)

Attempted: nheko

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q4nbk87zyv6bpxvx4idhbg8n033nb899-nheko-0.3.1
shrinking /nix/store/q4nbk87zyv6bpxvx4idhbg8n033nb899-nheko-0.3.1/bin/nheko
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q4nbk87zyv6bpxvx4idhbg8n033nb899-nheko-0.3.1/bin 
patching script interpreter paths in /nix/store/q4nbk87zyv6bpxvx4idhbg8n033nb899-nheko-0.3.1
checking for references to /build in /nix/store/q4nbk87zyv6bpxvx4idhbg8n033nb899-nheko-0.3.1...
postPatchMkspecs
/nix/store/q4nbk87zyv6bpxvx4idhbg8n033nb899-nheko-0.3.1
```
