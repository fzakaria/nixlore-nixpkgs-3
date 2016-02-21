From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wiki: Rust
Date: Sun, 21 Feb 2016 18:28:15 +0000
Message-ID: <13242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13242
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/wiki/Rust

ping @ehegnes @wizeman @globin  we need to move above Rust wiki page to manual.

### Additional Topics for the Manual

- How to package using `buildRustPackage` 
  - As we package a specific snapshot of `rustRegistry` you can't use newer (or `"*"`) versions in your `Cargo.toml`. Workaround: Check nixpkgs' `rustRegistry` and only use versions lower-or-equal-to the packages there. 
   - `depsSha256` sometimes needs to be bumped when we bump `rustRegistry`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13242
