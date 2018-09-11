From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-edit: 0.2.0 -> 0.3.0
Date: Tue, 11 Sep 2018 13:41:29 +0000
Message-ID: <46100.c420278684@nixpkgs.nixlore.dev>
In-Reply-To: <46100@nixpkgs.nixlore.dev>
References: <46100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46100#issuecomment-420278684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46100&attempt_id=d0b1027b-1acb-48ec-b12e-a72503476391)

Attempted: cargo-edit

Partial log (click to expand)
```
test src/manifest.rs - manifest::Manifest::remove_from_table (line 296) ... ok

test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kwsp82q6954wq1lxs5sxhy0qqq8pc77b-cargo-edit-0.3.0/bin
patching script interpreter paths in /nix/store/kwsp82q6954wq1lxs5sxhy0qqq8pc77b-cargo-edit-0.3.0
/nix/store/kwsp82q6954wq1lxs5sxhy0qqq8pc77b-cargo-edit-0.3.0
```
