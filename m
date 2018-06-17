From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pijul 0.8.0 -> 0.10.0
Date: Sun, 17 Jun 2018 17:32:04 +0000
Message-ID: <40622.c397893907@nixpkgs.nixlore.dev>
In-Reply-To: <40622@nixpkgs.nixlore.dev>
References: <40622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40622#issuecomment-397893907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40622&attempt_id=37efd05f-24fe-44f9-ad61-e1c265b2d8b6)

Attempted: pijul

Partial log (click to expand)
```
unpacking source archive /nix/store/3s6vdyzkly0mzhgbg2xq08n6mqrzgf2z-pijul-0.10.0.tar.gz
source root is pijul-0.10.0
unpacking source archive /nix/store/j36ha3n1ppvkfcksv3f978wanxvqnir3-pijul-0.10.0-vendor
patching sources
configuring
building
Running cargo build --release
error: the lock file needs to be updated but --frozen was passed to prevent this
builder for '/nix/store/a6p2s7vz0rdshbnhx8vh67h6g2x7s1rg-pijul-0.10.0.drv' failed with exit code 101
error: build of '/nix/store/a6p2s7vz0rdshbnhx8vh67h6g2x7s1rg-pijul-0.10.0.drv' failed
```
