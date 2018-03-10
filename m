From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bip: Fix build
Date: Sat, 10 Mar 2018 17:59:20 +0000
Message-ID: <36764.c372050057@nixpkgs.nixlore.dev>
In-Reply-To: <36764@nixpkgs.nixlore.dev>
References: <36764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36764#issuecomment-372050057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36764&attempt_id=b095ee1f-7ea9-4225-ae56-1bd8ee08d6cb)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n5adckmnq8y3m407m007s1isp1adaq4x-bip-0.8.9
shrinking /nix/store/n5adckmnq8y3m407m007s1isp1adaq4x-bip-0.8.9/bin/bip
shrinking /nix/store/n5adckmnq8y3m407m007s1isp1adaq4x-bip-0.8.9/bin/bipmkpw
gzipping man pages under /nix/store/n5adckmnq8y3m407m007s1isp1adaq4x-bip-0.8.9/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n5adckmnq8y3m407m007s1isp1adaq4x-bip-0.8.9/bin
patching script interpreter paths in /nix/store/n5adckmnq8y3m407m007s1isp1adaq4x-bip-0.8.9
checking for references to /build in /nix/store/n5adckmnq8y3m407m007s1isp1adaq4x-bip-0.8.9...
/nix/store/n5adckmnq8y3m407m007s1isp1adaq4x-bip-0.8.9
```
