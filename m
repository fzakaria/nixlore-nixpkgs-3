From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockhash: init at 0.3
Date: Sat, 19 May 2018 21:28:44 +0000
Message-ID: <40737.c390433843@nixpkgs.nixlore.dev>
In-Reply-To: <40737@nixpkgs.nixlore.dev>
References: <40737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40737#issuecomment-390433843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40737&attempt_id=8978967f-e4ae-4857-a104-aef341d5a735)

Attempted: blockhash

Partial log (click to expand)
```
Waf: Leaving directory `/build/source/build'
'install' finished successfully (0.143s)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q4r3vafp34mhf5byqk2z1xwgzcf5zvfs-blockhash-0.3
shrinking /nix/store/q4r3vafp34mhf5byqk2z1xwgzcf5zvfs-blockhash-0.3/bin/blockhash
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q4r3vafp34mhf5byqk2z1xwgzcf5zvfs-blockhash-0.3/bin
patching script interpreter paths in /nix/store/q4r3vafp34mhf5byqk2z1xwgzcf5zvfs-blockhash-0.3
checking for references to /build in /nix/store/q4r3vafp34mhf5byqk2z1xwgzcf5zvfs-blockhash-0.3...
/nix/store/q4r3vafp34mhf5byqk2z1xwgzcf5zvfs-blockhash-0.3
```
