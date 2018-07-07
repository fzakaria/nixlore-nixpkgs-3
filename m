From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: init at 2018-05-31
Date: Sat, 07 Jul 2018 02:17:36 +0000
Message-ID: <43018.c403181988@nixpkgs.nixlore.dev>
In-Reply-To: <43018@nixpkgs.nixlore.dev>
References: <43018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43018#issuecomment-403181988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43018&attempt_id=8c62a184-8c6c-4a97-9766-84f61f58601f)

Attempted: bazel-deps

Partial log (click to expand)
```
owner=client
cwd=/private/tmp/nix-build-bazel-deps-2018-05-31-deps.drv-0/output/external/scalac_rules_protobuf_java

Waiting for it to complete...
.............
~/output/external ~/source
~/source
fixed-output derivation produced path '/nix/store/73k0mmh89swix0inbaja2a2q4n2d11kz-bazel-deps-2018-05-31-deps' with sha256 hash '080lz22irpqryrx09m66kv35aqz2fk1xsz4yhwz56h9rpny8d9ac' instead of the expected hash '0d33zh40wk2qm7z7a777470k8dqiki0dlj00mqrl475kydc0xfxc'
cannot build derivation '/nix/store/qb351ls5yhr2b7fmp1lcsxy4db23g5kk-bazel-deps-2018-05-31.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qb351ls5yhr2b7fmp1lcsxy4db23g5kk-bazel-deps-2018-05-31.drv' failed
```
