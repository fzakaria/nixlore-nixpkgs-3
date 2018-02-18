From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecm-tools: init at 1.0.3
Date: Sun, 18 Feb 2018 20:01:35 +0000
Message-ID: <35131.c366543007@nixpkgs.nixlore.dev>
In-Reply-To: <35131@nixpkgs.nixlore.dev>
References: <35131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35131#issuecomment-366543007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35131&attempt_id=c1375a70-277f-4e99-a0a4-46c461dcc7d6)

Partial log (click to expand)
```
gcc  -o bin2ecm ecm.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mmz9cwlqd01a4ga0x5h7iar3w9ylxag2-ecm-tools-1.0.3
shrinking /nix/store/mmz9cwlqd01a4ga0x5h7iar3w9ylxag2-ecm-tools-1.0.3/bin/bin2ecm
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mmz9cwlqd01a4ga0x5h7iar3w9ylxag2-ecm-tools-1.0.3/bin
patching script interpreter paths in /nix/store/mmz9cwlqd01a4ga0x5h7iar3w9ylxag2-ecm-tools-1.0.3
checking for references to /build in /nix/store/mmz9cwlqd01a4ga0x5h7iar3w9ylxag2-ecm-tools-1.0.3...
/nix/store/mmz9cwlqd01a4ga0x5h7iar3w9ylxag2-ecm-tools-1.0.3
```
