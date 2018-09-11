From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-edit: 0.2.0 -> 0.3.0
Date: Tue, 11 Sep 2018 20:22:15 +0000
Message-ID: <46100.c420412140@nixpkgs.nixlore.dev>
In-Reply-To: <46100@nixpkgs.nixlore.dev>
References: <46100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46100#issuecomment-420412140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46100&attempt_id=5866d86c-71f6-42e9-a97e-f88e1dd89710)

Attempted: cargo-edit

Partial log (click to expand)
```
test src/manifest.rs - manifest::Manifest::remove_from_table (line 296) ... ok

test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a6x5qpj82wysbmjmlfcpvhgdxw1zphhs-cargo-edit-0.3.0/bin
patching script interpreter paths in /nix/store/a6x5qpj82wysbmjmlfcpvhgdxw1zphhs-cargo-edit-0.3.0
/nix/store/a6x5qpj82wysbmjmlfcpvhgdxw1zphhs-cargo-edit-0.3.0
```
