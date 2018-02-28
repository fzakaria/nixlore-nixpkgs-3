From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] securefs: 0.3.2 -> 0.8.1
Date: Wed, 28 Feb 2018 04:10:47 +0000
Message-ID: <36017.c369115579@nixpkgs.nixlore.dev>
In-Reply-To: <36017@nixpkgs.nixlore.dev>
References: <36017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36017#issuecomment-369115579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36017&attempt_id=19283ad7-462c-4975-a08a-253d8a34df7b)

Partial log (click to expand)
```
-- Install configuration: "Release"
-- Installing: /nix/store/r1icgafqy02cz35kjkxr86hxj8mj1nyv-securefs-0.8.1/bin/securefs
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r1icgafqy02cz35kjkxr86hxj8mj1nyv-securefs-0.8.1
shrinking /nix/store/r1icgafqy02cz35kjkxr86hxj8mj1nyv-securefs-0.8.1/bin/securefs
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r1icgafqy02cz35kjkxr86hxj8mj1nyv-securefs-0.8.1/bin 
patching script interpreter paths in /nix/store/r1icgafqy02cz35kjkxr86hxj8mj1nyv-securefs-0.8.1
checking for references to /tmp/nix-build-securefs-0.8.1.drv-0 in /nix/store/r1icgafqy02cz35kjkxr86hxj8mj1nyv-securefs-0.8.1...
/nix/store/r1icgafqy02cz35kjkxr86hxj8mj1nyv-securefs-0.8.1
```
