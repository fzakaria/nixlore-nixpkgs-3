From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bup: 0.29.1 -> 0.29.2
Date: Sat, 03 Nov 2018 02:35:39 +0000
Message-ID: <49664.c435554025@nixpkgs.nixlore.dev>
In-Reply-To: <49664@nixpkgs.nixlore.dev>
References: <49664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49664#issuecomment-435554025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49664&attempt_id=420a0ea4-23b9-4306-aa5e-4a20e003983b)

Attempted: bup

Partial log (click to expand)
```
cannot build derivation '/nix/store/rjdfl888ijhk0pglgmp82sqzqn3njf3s-x509-system-1.6.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/yf0rxx9f8d2gkp3142y92cy24sx9whl8-x509-validation-1.6.10.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/7bq9pd8bc1wl7xwv2dyf1h6m8nqwc7zb-conduit-1.3.1.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/b6b0kx7ca9r4vbv699kayjb56slk2v6f-tls-1.4.1.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/zcdspg6kqnqnks4j8kybxfnk2b930bz8-connection-0.2.8.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/wfz64ymvs9h2vg8iiw0zyglawz753shs-yaml-0.8.32.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/5x3yjvpmpmzkd2acam34fzp5j2sk3jqj-http-client-tls-0.3.5.3.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/ls113fn7imlxr5bhddilxr52j56lnq81-pandoc-2.2.1.drv': 40 dependencies couldn't be built
cannot build derivation '/nix/store/pn6ky0nqg2pg7h63lgxfg6jk5ngk94j5-bup-0.29.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pn6ky0nqg2pg7h63lgxfg6jk5ngk94j5-bup-0.29.2.drv' failed
```
