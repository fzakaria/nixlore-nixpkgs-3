From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xca: 1.4.0 -> 1.4.1
Date: Thu, 15 Mar 2018 20:15:28 +0000
Message-ID: <37143.c373508546@nixpkgs.nixlore.dev>
In-Reply-To: <37143@nixpkgs.nixlore.dev>
References: <37143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37143#issuecomment-373508546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37143&attempt_id=f91ff604-685f-4574-9d34-c02a23b5f740)

Attempted: xca

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zbqzc6j7104bdpdmpxzj8i11dsxmp3h4-xca-1.4.1
shrinking /nix/store/zbqzc6j7104bdpdmpxzj8i11dsxmp3h4-xca-1.4.1/bin/xca
shrinking /nix/store/zbqzc6j7104bdpdmpxzj8i11dsxmp3h4-xca-1.4.1/bin/xca_db_stat
gzipping man pages under /nix/store/zbqzc6j7104bdpdmpxzj8i11dsxmp3h4-xca-1.4.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zbqzc6j7104bdpdmpxzj8i11dsxmp3h4-xca-1.4.1/bin 
patching script interpreter paths in /nix/store/zbqzc6j7104bdpdmpxzj8i11dsxmp3h4-xca-1.4.1
checking for references to /tmp/nix-build-xca-1.4.1.drv-0 in /nix/store/zbqzc6j7104bdpdmpxzj8i11dsxmp3h4-xca-1.4.1...
postPatchMkspecs
/nix/store/zbqzc6j7104bdpdmpxzj8i11dsxmp3h4-xca-1.4.1
```
