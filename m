From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.7 -> 1.4.9; tested on nixos
Date: Sat, 30 Jun 2018 22:14:24 +0000
Message-ID: <42826.c401569459@nixpkgs.nixlore.dev>
In-Reply-To: <42826@nixpkgs.nixlore.dev>
References: <42826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42826#issuecomment-401569459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42826&attempt_id=3369e726-9c3b-4618-9a3f-2c892eb5de88)

Attempted: sbcl

Partial log (click to expand)
```

WARNING! Some of the contrib modules did not build successfully or pass
their self-tests. Failed contribs:"
  sb-concurrency

real    4m41.377s
user    4m8.495s
sys     1m28.466s
builder for '/nix/store/7jfd9jhp4s3y2acwfb0qnff09zm2ym5j-sbcl-1.4.9.drv' failed with exit code 1
error: build of '/nix/store/7jfd9jhp4s3y2acwfb0qnff09zm2ym5j-sbcl-1.4.9.drv' failed
```
