From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: enable rarpd
Date: Sun, 15 Apr 2018 08:47:03 +0000
Message-ID: <38956.c381390453@nixpkgs.nixlore.dev>
In-Reply-To: <38956@nixpkgs.nixlore.dev>
References: <38956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38956#issuecomment-381390453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38956&attempt_id=7b02f70c-ea8a-4a99-a7fe-47810dd4ea75)

Attempted: iputils

Partial log (click to expand)
```
shrinking /nix/store/mqpwh5ljkjslapmqlrmv4j31ics7ppkv-iputils-20161105/bin/arping
shrinking /nix/store/mqpwh5ljkjslapmqlrmv4j31ics7ppkv-iputils-20161105/bin/clockdiff
shrinking /nix/store/mqpwh5ljkjslapmqlrmv4j31ics7ppkv-iputils-20161105/bin/tracepath
shrinking /nix/store/mqpwh5ljkjslapmqlrmv4j31ics7ppkv-iputils-20161105/bin/ping
gzipping man pages under /nix/store/mqpwh5ljkjslapmqlrmv4j31ics7ppkv-iputils-20161105/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mqpwh5ljkjslapmqlrmv4j31ics7ppkv-iputils-20161105/bin
patching script interpreter paths in /nix/store/mqpwh5ljkjslapmqlrmv4j31ics7ppkv-iputils-20161105
checking for references to /build in /nix/store/mqpwh5ljkjslapmqlrmv4j31ics7ppkv-iputils-20161105...
/nix/store/mqpwh5ljkjslapmqlrmv4j31ics7ppkv-iputils-20161105
```
