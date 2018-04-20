From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: 3.9.2 -> 3.9.3
Date: Fri, 20 Apr 2018 05:55:31 +0000
Message-ID: <39187.c382986665@nixpkgs.nixlore.dev>
In-Reply-To: <39187@nixpkgs.nixlore.dev>
References: <39187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39187#issuecomment-382986665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39187&attempt_id=b48a5bab-c9e7-4c2f-914c-63cf749d4563)

Attempted: supercollider

Partial log (click to expand)
```
shrinking /nix/store/4df1kln3lsykm88ncw2pmjiafy2h8ma1-supercollider-3.9.3/bin/scsynth
shrinking /nix/store/4df1kln3lsykm88ncw2pmjiafy2h8ma1-supercollider-3.9.3/bin/supernova
shrinking /nix/store/4df1kln3lsykm88ncw2pmjiafy2h8ma1-supercollider-3.9.3/bin/sclang
shrinking /nix/store/4df1kln3lsykm88ncw2pmjiafy2h8ma1-supercollider-3.9.3/bin/scide
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4df1kln3lsykm88ncw2pmjiafy2h8ma1-supercollider-3.9.3/lib  /nix/store/4df1kln3lsykm88ncw2pmjiafy2h8ma1-supercollider-3.9.3/bin
patching script interpreter paths in /nix/store/4df1kln3lsykm88ncw2pmjiafy2h8ma1-supercollider-3.9.3
checking for references to /build in /nix/store/4df1kln3lsykm88ncw2pmjiafy2h8ma1-supercollider-3.9.3...
postPatchMkspecs
postPatchMkspecs
```
