From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2: 2.5.0 -> 2.6.0
Date: Wed, 23 May 2018 11:07:52 +0000
Message-ID: <40977.c391308587@nixpkgs.nixlore.dev>
In-Reply-To: <40977@nixpkgs.nixlore.dev>
References: <40977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40977#issuecomment-391308587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40977&attempt_id=4b3749fd-89bd-4ae9-b077-1111374142c8)

Attempted: radare2

Partial log (click to expand)
```
shrinking /nix/store/85asc3wj4s302nqhnrrjsapf5rmsk6ry-radare2-2.6.0/lib/libr_socket.so.2.6.0
shrinking /nix/store/85asc3wj4s302nqhnrrjsapf5rmsk6ry-radare2-2.6.0/lib/libr_crypto.so.2.6.0
shrinking /nix/store/85asc3wj4s302nqhnrrjsapf5rmsk6ry-radare2-2.6.0/lib/libr_hash.so.2.6.0
shrinking /nix/store/85asc3wj4s302nqhnrrjsapf5rmsk6ry-radare2-2.6.0/lib/libr_util.so.2.6.0
gzipping man pages under /nix/store/85asc3wj4s302nqhnrrjsapf5rmsk6ry-radare2-2.6.0/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/85asc3wj4s302nqhnrrjsapf5rmsk6ry-radare2-2.6.0/lib  /nix/store/85asc3wj4s302nqhnrrjsapf5rmsk6ry-radare2-2.6.0/bin
patching script interpreter paths in /nix/store/85asc3wj4s302nqhnrrjsapf5rmsk6ry-radare2-2.6.0
checking for references to /build in /nix/store/85asc3wj4s302nqhnrrjsapf5rmsk6ry-radare2-2.6.0...
/nix/store/85asc3wj4s302nqhnrrjsapf5rmsk6ry-radare2-2.6.0
```
