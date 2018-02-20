From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joe: 4.4 -> 4.6
Date: Tue, 20 Feb 2018 23:26:45 +0000
Message-ID: <35255.c367157594@nixpkgs.nixlore.dev>
In-Reply-To: <35255@nixpkgs.nixlore.dev>
References: <35255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35255#issuecomment-367157594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35255&attempt_id=a113ca20-38c4-4829-9746-e56ee9e1194e)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/joe-4.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n5fjzh1ji2fhk1r8y5ky4zap61wrzpm8-joe-4.6
shrinking /nix/store/n5fjzh1ji2fhk1r8y5ky4zap61wrzpm8-joe-4.6/bin/joe
gzipping man pages under /nix/store/n5fjzh1ji2fhk1r8y5ky4zap61wrzpm8-joe-4.6/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n5fjzh1ji2fhk1r8y5ky4zap61wrzpm8-joe-4.6/bin
patching script interpreter paths in /nix/store/n5fjzh1ji2fhk1r8y5ky4zap61wrzpm8-joe-4.6
checking for references to /build in /nix/store/n5fjzh1ji2fhk1r8y5ky4zap61wrzpm8-joe-4.6...
/nix/store/n5fjzh1ji2fhk1r8y5ky4zap61wrzpm8-joe-4.6
```
