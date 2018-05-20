From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 0ad: 0.0.22 -> 0.0.23
Date: Sun, 20 May 2018 10:42:26 +0000
Message-ID: <40807.c390472090@nixpkgs.nixlore.dev>
In-Reply-To: <40807@nixpkgs.nixlore.dev>
References: <40807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40807#issuecomment-390472090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40807&attempt_id=fbde6f99-c229-4e17-919c-5d966a4fcecd)

Attempted: zeroad

Partial log (click to expand)
```
shrinking /nix/store/4r3nr10ayvi6686krwb4m8l3c0ni09y7-0ad-0.0.23/bin/ActorEditor
shrinking /nix/store/4r3nr10ayvi6686krwb4m8l3c0ni09y7-0ad-0.0.23/lib/0ad/libAtlasUI.so
shrinking /nix/store/4r3nr10ayvi6686krwb4m8l3c0ni09y7-0ad-0.0.23/lib/0ad/libCollada.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4r3nr10ayvi6686krwb4m8l3c0ni09y7-0ad-0.0.23/lib  /nix/store/4r3nr10ayvi6686krwb4m8l3c0ni09y7-0ad-0.0.23/bin
patching script interpreter paths in /nix/store/4r3nr10ayvi6686krwb4m8l3c0ni09y7-0ad-0.0.23
checking for references to /build in /nix/store/4r3nr10ayvi6686krwb4m8l3c0ni09y7-0ad-0.0.23...
building '/nix/store/3j9j5x93pivmz1a9s7sxc5pvmzsbp33d-zeroad-0.0.23.drv'...
created 9 symlinks in user environment
/nix/store/6i6d3rnic6jlkc6w1r9anr4gdrw458rm-zeroad-0.0.23
```
