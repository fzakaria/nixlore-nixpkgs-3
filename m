From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: 0.100.1 -> 0.100.2
Date: Tue, 16 Oct 2018 07:54:17 +0000
Message-ID: <48541.c430138002@nixpkgs.nixlore.dev>
In-Reply-To: <48541@nixpkgs.nixlore.dev>
References: <48541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48541#issuecomment-430138002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48541&attempt_id=d7dc09bb-198d-49bb-b066-1bb5d807eeb6)

Attempted: clamav

Partial log (click to expand)
```
shrinking /nix/store/2x8968583alb6j2npx8m1wggx9kanz60-clamav-0.100.2/lib/libclamunrar_iface.so.7.1.1
shrinking /nix/store/2x8968583alb6j2npx8m1wggx9kanz60-clamav-0.100.2/lib/libclamunrar.so.7.1.1
gzipping man pages under /nix/store/2x8968583alb6j2npx8m1wggx9kanz60-clamav-0.100.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2x8968583alb6j2npx8m1wggx9kanz60-clamav-0.100.2/lib  /nix/store/2x8968583alb6j2npx8m1wggx9kanz60-clamav-0.100.2/bin  /nix/store/2x8968583alb6j2npx8m1wggx9kanz60-clamav-0.100.2/sbin
patching script interpreter paths in /nix/store/2x8968583alb6j2npx8m1wggx9kanz60-clamav-0.100.2
/nix/store/2x8968583alb6j2npx8m1wggx9kanz60-clamav-0.100.2/bin/clamav-config: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2x8968583alb6j2npx8m1wggx9kanz60-clamav-0.100.2...
moving /nix/store/2x8968583alb6j2npx8m1wggx9kanz60-clamav-0.100.2/sbin/* to /nix/store/2x8968583alb6j2npx8m1wggx9kanz60-clamav-0.100.2/bin
/nix/store/2x8968583alb6j2npx8m1wggx9kanz60-clamav-0.100.2
```
