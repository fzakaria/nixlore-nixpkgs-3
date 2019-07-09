From: "cdyson37" <cdyson37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-jsonrpc-server bad checksum in 19.03
Date: Tue, 09 Jul 2019 10:42:17 +0000
Message-ID: <64485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64485
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/ed3895a9870816af1e968b1485543212ac2bac13/pkgs/development/python-modules/python-jsonrpc-server/default.nix#L14

The checksum has changed (!)
```
$ nix-prefetch-url --unpack --print-path http://github.com/palantir/python-jsonrpc-server/archive/0.0.2.tar.gz
unpacking...
[0.0 MiB DL]
07n2f0k7w5ld1bkfadzjvqr1s9crg6zsxnl5x3qz28jhpw5qaxm0
/nix/store/a2zxg3zpr8g9c25l4z380yfq4fmgcjhr-0.0.2.tar.gz
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64485
