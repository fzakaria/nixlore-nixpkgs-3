From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1_0: 1.1.0h -> 1.1.0i
Date: Wed, 15 Aug 2018 20:09:55 +0000
Message-ID: <45080.c413319968@nixpkgs.nixlore.dev>
In-Reply-To: <45080@nixpkgs.nixlore.dev>
References: <45080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45080#issuecomment-413319968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45080&attempt_id=0892b65a-43e5-4ef0-a137-0d5c75f6acaf)

Attempted: openssl_1_1_0

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/1nkqp10d52palcd3h52p4zwpjgw37dxj-openssl-1.1.0i
checking for references to /build in /nix/store/1nkqp10d52palcd3h52p4zwpjgw37dxj-openssl-1.1.0i...
shrinking RPATHs of ELF executables and libraries in /nix/store/l80q0z0byz5kf2p6w96gah7yh4nrsmax-openssl-1.1.0i-man
gzipping man pages under /nix/store/l80q0z0byz5kf2p6w96gah7yh4nrsmax-openssl-1.1.0i-man/share/man/
patching script interpreter paths in /nix/store/l80q0z0byz5kf2p6w96gah7yh4nrsmax-openssl-1.1.0i-man
checking for references to /build in /nix/store/l80q0z0byz5kf2p6w96gah7yh4nrsmax-openssl-1.1.0i-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/nhlmcg5xq7wn3l4b4knv7zb633rdafpl-openssl-1.1.0i-debug
patching script interpreter paths in /nix/store/nhlmcg5xq7wn3l4b4knv7zb633rdafpl-openssl-1.1.0i-debug
checking for references to /build in /nix/store/nhlmcg5xq7wn3l4b4knv7zb633rdafpl-openssl-1.1.0i-debug...
/nix/store/a0411vpxshbswssv97zylc62md0wgqgs-openssl-1.1.0i-bin
```
