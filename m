From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.28.1 -> 1.28.2
Date: Wed, 28 Mar 2018 17:20:37 +0000
Message-ID: <38010.c376966657@nixpkgs.nixlore.dev>
In-Reply-To: <38010@nixpkgs.nixlore.dev>
References: <38010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38010#issuecomment-376966657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38010&attempt_id=9036150c-902b-4358-af04-88170ba3e189)

Attempted: busybox

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6hb5pdrhbqaadszay9afnvh87r7zkyfy-busybox-1.28.2
shrinking /nix/store/6hb5pdrhbqaadszay9afnvh87r7zkyfy-busybox-1.28.2/bin/busybox
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6hb5pdrhbqaadszay9afnvh87r7zkyfy-busybox-1.28.2/bin  /nix/store/6hb5pdrhbqaadszay9afnvh87r7zkyfy-busybox-1.28.2/sbin
patching script interpreter paths in /nix/store/6hb5pdrhbqaadszay9afnvh87r7zkyfy-busybox-1.28.2
checking for references to /build in /nix/store/6hb5pdrhbqaadszay9afnvh87r7zkyfy-busybox-1.28.2...
moving /nix/store/6hb5pdrhbqaadszay9afnvh87r7zkyfy-busybox-1.28.2/sbin/* to /nix/store/6hb5pdrhbqaadszay9afnvh87r7zkyfy-busybox-1.28.2/bin
/nix/store/6hb5pdrhbqaadszay9afnvh87r7zkyfy-busybox-1.28.2
```
