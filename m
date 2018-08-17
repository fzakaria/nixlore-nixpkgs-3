From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.13 -> 2.4.14
Date: Fri, 17 Aug 2018 08:35:49 +0000
Message-ID: <45217.c413797422@nixpkgs.nixlore.dev>
In-Reply-To: <45217@nixpkgs.nixlore.dev>
References: <45217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45217#issuecomment-413797422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45217&attempt_id=01bcc624-6d3e-4d5f-a52c-8c720d097843)

Attempted: igv

Partial log (click to expand)
```
'lib/batik-codec-1.10.jar' -> '/nix/store/2xs3xvsn6x4j2965arpwz96m1vllgg76-igv-2.4.14/share/lib/batik-codec-1.10.jar'
'lib/log4j-core-2.11.0.jar' -> '/nix/store/2xs3xvsn6x4j2965arpwz96m1vllgg76-igv-2.4.14/share/lib/log4j-core-2.11.0.jar'
'readme.txt' -> '/nix/store/2xs3xvsn6x4j2965arpwz96m1vllgg76-igv-2.4.14/share/readme.txt'
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2xs3xvsn6x4j2965arpwz96m1vllgg76-igv-2.4.14/bin
patching script interpreter paths in /nix/store/2xs3xvsn6x4j2965arpwz96m1vllgg76-igv-2.4.14
/nix/store/2xs3xvsn6x4j2965arpwz96m1vllgg76-igv-2.4.14/share/igv.command: interpreter directive changed from "/bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
/nix/store/2xs3xvsn6x4j2965arpwz96m1vllgg76-igv-2.4.14/share/igv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
/nix/store/2xs3xvsn6x4j2965arpwz96m1vllgg76-igv-2.4.14
```
