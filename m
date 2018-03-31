From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.6.0 -> 1.6.1
Date: Sat, 31 Mar 2018 08:46:15 +0000
Message-ID: <38192.c377677525@nixpkgs.nixlore.dev>
In-Reply-To: <38192@nixpkgs.nixlore.dev>
References: <38192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38192#issuecomment-377677525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38192&attempt_id=2a60cd39-16e0-4c90-b1ee-98ba5c2ec390)

Attempted: opendht

Partial log (click to expand)
```
shrinking /nix/store/gmz7glv9gwdfskl3pfw4bbfcg92lh3bq-opendht-1.6.1/bin/dhtscanner
shrinking /nix/store/gmz7glv9gwdfskl3pfw4bbfcg92lh3bq-opendht-1.6.1/bin/dhtchat
shrinking /nix/store/gmz7glv9gwdfskl3pfw4bbfcg92lh3bq-opendht-1.6.1/bin/dhtnode
shrinking /nix/store/gmz7glv9gwdfskl3pfw4bbfcg92lh3bq-opendht-1.6.1/lib/libopendht.so.0.0.0
gzipping man pages under /nix/store/gmz7glv9gwdfskl3pfw4bbfcg92lh3bq-opendht-1.6.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gmz7glv9gwdfskl3pfw4bbfcg92lh3bq-opendht-1.6.1/lib  /nix/store/gmz7glv9gwdfskl3pfw4bbfcg92lh3bq-opendht-1.6.1/bin
patching script interpreter paths in /nix/store/gmz7glv9gwdfskl3pfw4bbfcg92lh3bq-opendht-1.6.1
checking for references to /build in /nix/store/gmz7glv9gwdfskl3pfw4bbfcg92lh3bq-opendht-1.6.1...
/nix/store/gmz7glv9gwdfskl3pfw4bbfcg92lh3bq-opendht-1.6.1
```
