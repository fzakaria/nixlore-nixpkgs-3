From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrk: 4.0.2 -> 4.1.0
Date: Wed, 28 Feb 2018 05:18:41 +0000
Message-ID: <36093.c369124748@nixpkgs.nixlore.dev>
In-Reply-To: <36093@nixpkgs.nixlore.dev>
References: <36093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36093#issuecomment-369124748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36093&attempt_id=bfc1dcca-7100-480b-90fe-3ec03396faea)

Partial log (click to expand)
```
LINK wrk
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jvh5087w916pfycdqmrjlgvlzhdzj6bw-wrk-4.1.0
shrinking /nix/store/jvh5087w916pfycdqmrjlgvlzhdzj6bw-wrk-4.1.0/bin/wrk
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jvh5087w916pfycdqmrjlgvlzhdzj6bw-wrk-4.1.0/bin 
patching script interpreter paths in /nix/store/jvh5087w916pfycdqmrjlgvlzhdzj6bw-wrk-4.1.0
checking for references to /tmp/nix-build-wrk-4.1.0.drv-0 in /nix/store/jvh5087w916pfycdqmrjlgvlzhdzj6bw-wrk-4.1.0...
/nix/store/jvh5087w916pfycdqmrjlgvlzhdzj6bw-wrk-4.1.0
```
