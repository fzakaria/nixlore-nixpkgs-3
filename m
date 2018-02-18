From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecm-tools: init at 1.0.3
Date: Sun, 18 Feb 2018 20:01:25 +0000
Message-ID: <35131.c366542995@nixpkgs.nixlore.dev>
In-Reply-To: <35131@nixpkgs.nixlore.dev>
References: <35131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35131#issuecomment-366542995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35131&attempt_id=8a8dc8a7-b24c-4f07-871e-2322355659d8)

Partial log (click to expand)
```
gcc  -o bin2ecm ecm.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bi0yac356s7hkbvl11jwcg1g2a1xv59w-ecm-tools-1.0.3
shrinking /nix/store/bi0yac356s7hkbvl11jwcg1g2a1xv59w-ecm-tools-1.0.3/bin/bin2ecm
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bi0yac356s7hkbvl11jwcg1g2a1xv59w-ecm-tools-1.0.3/bin 
patching script interpreter paths in /nix/store/bi0yac356s7hkbvl11jwcg1g2a1xv59w-ecm-tools-1.0.3
checking for references to /tmp/nix-build-ecm-tools-1.0.3.drv-0 in /nix/store/bi0yac356s7hkbvl11jwcg1g2a1xv59w-ecm-tools-1.0.3...
/nix/store/bi0yac356s7hkbvl11jwcg1g2a1xv59w-ecm-tools-1.0.3
```
