From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pijul 0.8.0 -> 0.10.0
Date: Sun, 17 Jun 2018 17:36:07 +0000
Message-ID: <40622.c397894152@nixpkgs.nixlore.dev>
In-Reply-To: <40622@nixpkgs.nixlore.dev>
References: <40622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40622#issuecomment-397894152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40622&attempt_id=56648bf5-42ba-4b31-8298-06cda502e4fb)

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
builder for '/nix/store/a7cc6x79av56zkh3x7mjxz5dq9b26c1h-pijul-0.10.0.drv' failed with exit code 101
error: build of '/nix/store/a7cc6x79av56zkh3x7mjxz5dq9b26c1h-pijul-0.10.0.drv' failed
```
