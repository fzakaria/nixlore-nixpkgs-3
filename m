From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_2_8: 2.8.0 -> 2.8.1
Date: Wed, 03 Oct 2018 15:23:25 +0000
Message-ID: <47769.c426678527@nixpkgs.nixlore.dev>
In-Reply-To: <47769@nixpkgs.nixlore.dev>
References: <47769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47769#issuecomment-426678527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47769&attempt_id=6f0daf78-8ed2-4929-92f4-76b507bd7a17)

Attempted: libressl_2_8

Partial log (click to expand)
```
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iya0j0mavkafnqapc4qygaqqirx7aqp4-libressl-2.8.1/lib
patching script interpreter paths in /nix/store/iya0j0mavkafnqapc4qygaqqirx7aqp4-libressl-2.8.1
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/56xjf00crpl0d4dgld913gpzpkva36h6-libressl-2.8.1-man
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
Moving /nix/store/0drsaw0amys2wyd9f7b68y4pbzgh8vr7-libressl-2.8.1-bin/bin/nc to /nix/store/yg0wficj8ccwbzbcnn9cs69gw4rq9adc-libressl-2.8.1-nc/bin/nc
rmdir: failed to remove '/nix/store/0drsaw0amys2wyd9f7b68y4pbzgh8vr7-libressl-2.8.1-bin/bin': Directory not empty
Moving /nix/store/56xjf00crpl0d4dgld913gpzpkva36h6-libressl-2.8.1-man/share/man/man1/nc.1 to /nix/store/yg0wficj8ccwbzbcnn9cs69gw4rq9adc-libressl-2.8.1-nc/share/man/man1/nc.1
rmdir: failed to remove '/nix/store/56xjf00crpl0d4dgld913gpzpkva36h6-libressl-2.8.1-man/share/man/man1': Directory not empty
```
