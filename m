From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.7 -> 1.4.9; tested on nixos
Date: Sun, 01 Jul 2018 19:19:01 +0000
Message-ID: <42826.c401627029@nixpkgs.nixlore.dev>
In-Reply-To: <42826@nixpkgs.nixlore.dev>
References: <42826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42826#issuecomment-401627029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42826&attempt_id=adfa6b99-f888-4d33-b700-dbf9dba6042f)

Attempted: sbcl

Partial log (click to expand)
```

WARNING! Some of the contrib modules did not build successfully or pass
their self-tests. Failed contribs:"
  sb-concurrency

real    4m49.506s
user    4m8.483s
sys     1m28.323s
builder for '/nix/store/dd2qps6wv47s5wq3fzngd7cfz7nrn3k2-sbcl-1.4.9.drv' failed with exit code 1
error: build of '/nix/store/dd2qps6wv47s5wq3fzngd7cfz7nrn3k2-sbcl-1.4.9.drv' failed
```
