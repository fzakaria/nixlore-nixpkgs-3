From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Rust updates
Date: Sun, 20 Mar 2016 20:50:44 +0000
Message-ID: <14088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14088
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails to build cargo:

```
 Downloading regex v0.1.58 (registry file:///nix/store/xj4i6hmks3wv5mdnanncrn8kwwjzip0z-rustRegistry-2016-03-20-a8f5a24)
unable to get packages from source

Caused by:
  failed to parse manifest at `/nix/store/gqidn6a0k6sz7psxi0imnwfkhjij9lf3-cargo-2016-03-20-fetch/registry/src/-ce71226a1be9ab73/regex-0.1.58/Cargo.toml`

Caused by:
  expected a value of type `string` for the key `lib.name`
builder for ‘/nix/store/am9p1970s3a45hpq7f56nkcik22bzfj1-cargo-2016-03-20-fetch.drv’ failed with exit code 101
cannot build derivation ‘/nix/store/fx7lrj7kvbmypysx6i4cdrm7yrslzwrn-cargo-2016-03-20.drv’: 1 dependencies couldn't be built
```

Maybe someone knows what's going on here?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14088
base-commit: b6aa08878d9766804c07ff586fa7bfd1dc433e95
