From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlite{,-analyzer}: use the same src
Date: Wed, 23 May 2018 10:00:50 +0000
Message-ID: <40945.c391292401@nixpkgs.nixlore.dev>
In-Reply-To: <40945@nixpkgs.nixlore.dev>
References: <40945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40945#issuecomment-391292401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40945&attempt_id=0bcf71c7-c2a6-498a-8918-728bc02defb3)

Attempted: sqlite, sqlite-analyzer

Partial log (click to expand)
```
cannot build derivation '/nix/store/z6qwflplis5194pn8d04bh2x94nl3jjq-unzip-6.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hb4i486vzyk6awrl02n60631byh212rw-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/yw20pb6q84kklssw2w318im2csf9dv3x-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nkdqrgrjz6vd075a49klb8zlw1bs9cy8-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/admrxn9b1slqc5wih8iq59hv83h041xf-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/n0hac5fh777kcqsphixczjs459rj3nf4-curl-7.60.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/jijyw5dk8whi6g7fmdcwqpw1id5dvwa9-source.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/yn0ayy81lav77yfx64cf5d5b06flvkh1-sqlite-3.23.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/y6a2lp00197kqim7d557v15fbp09jmja-sqlite-analyzer-3.23.1.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/y6a2lp00197kqim7d557v15fbp09jmja-sqlite-analyzer-3.23.1.drv', '/nix/store/yn0ayy81lav77yfx64cf5d5b06flvkh1-sqlite-3.23.1.drv' failed
```
