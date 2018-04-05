From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesos: fix on darwin by disabling java interface
Date: Thu, 05 Apr 2018 18:46:17 +0000
Message-ID: <38468.c379038379@nixpkgs.nixlore.dev>
In-Reply-To: <38468@nixpkgs.nixlore.dev>
References: <38468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38468#issuecomment-379038379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38468&attempt_id=b82777c2-62e7-44a9-840d-098817fd9557)

Attempted: leveldb

The following builds were skipped because they don't evaluate on aarch64-linux: mesos

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (0.23 MiB download, 2.58 MiB unpacked):
  /nix/store/pjfjyyc2334yznd45xn5gikn586fln3m-leveldb-1.18
copying path '/nix/store/pjfjyyc2334yznd45xn5gikn586fln3m-leveldb-1.18' from 'https://cache.nixos.org'...
/nix/store/pjfjyyc2334yznd45xn5gikn586fln3m-leveldb-1.18
```
