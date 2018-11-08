From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texmaker: 5.0.2 -> 5.0.3
Date: Thu, 08 Nov 2018 18:13:14 +0000
Message-ID: <49926.c437101192@nixpkgs.nixlore.dev>
In-Reply-To: <49926@nixpkgs.nixlore.dev>
References: <49926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49926#issuecomment-437101192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49926&attempt_id=dc8d8681-430f-4015-8441-c97d317c32d3)

Attempted: texmaker

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/chkzc7pv2kkx04hk52fcmfrqsqw1fvpj-texmaker-5.0.3
shrinking /nix/store/chkzc7pv2kkx04hk52fcmfrqsqw1fvpj-texmaker-5.0.3/bin/texmaker
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/chkzc7pv2kkx04hk52fcmfrqsqw1fvpj-texmaker-5.0.3/bin
patching script interpreter paths in /nix/store/chkzc7pv2kkx04hk52fcmfrqsqw1fvpj-texmaker-5.0.3
checking for references to /build in /nix/store/chkzc7pv2kkx04hk52fcmfrqsqw1fvpj-texmaker-5.0.3...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/chkzc7pv2kkx04hk52fcmfrqsqw1fvpj-texmaker-5.0.3
```
