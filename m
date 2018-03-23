From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: provide debug info, separately, don't disable unwind tables
Date: Fri, 23 Mar 2018 19:01:03 +0000
Message-ID: <37710.c375768019@nixpkgs.nixlore.dev>
In-Reply-To: <37710@nixpkgs.nixlore.dev>
References: <37710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37710#issuecomment-375768019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37710&attempt_id=c793d792-0ef4-4c0d-97cb-cbc7a25a3033)

Attempted: musl

Partial log (click to expand)
```
wrong ELF type
wrong ELF type
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/9vzqa5r0zlbnjhwlmkqc7ddg9mggpma6-musl-1.1.19-dev
patching script interpreter paths in /nix/store/9vzqa5r0zlbnjhwlmkqc7ddg9mggpma6-musl-1.1.19-dev
checking for references to /tmp/nix-build-musl-1.1.19.drv-0 in /nix/store/9vzqa5r0zlbnjhwlmkqc7ddg9mggpma6-musl-1.1.19-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/6xbwzrsv47f83agsi31wc2x8hyv24c1s-musl-1.1.19-debug
patching script interpreter paths in /nix/store/6xbwzrsv47f83agsi31wc2x8hyv24c1s-musl-1.1.19-debug
checking for references to /tmp/nix-build-musl-1.1.19.drv-0 in /nix/store/6xbwzrsv47f83agsi31wc2x8hyv24c1s-musl-1.1.19-debug...
/nix/store/srqs27wjlpsrsc1k3r9xqbfljh6v8x56-musl-1.1.19
```
