From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-edit: 0.2.0 -> 0.3.0
Date: Tue, 11 Sep 2018 20:15:05 +0000
Message-ID: <46100.c420409985@nixpkgs.nixlore.dev>
In-Reply-To: <46100@nixpkgs.nixlore.dev>
References: <46100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46100#issuecomment-420409985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46100&attempt_id=172ebeb3-8e66-4761-9b8d-14763253c168)

Attempted: cargo-edit

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pbw04kiwi74x38qwhkgcsprf9awgbb7l-cargo-edit-0.3.0
shrinking /nix/store/pbw04kiwi74x38qwhkgcsprf9awgbb7l-cargo-edit-0.3.0/bin/cargo-rm
shrinking /nix/store/pbw04kiwi74x38qwhkgcsprf9awgbb7l-cargo-edit-0.3.0/bin/cargo-add
shrinking /nix/store/pbw04kiwi74x38qwhkgcsprf9awgbb7l-cargo-edit-0.3.0/bin/cargo-upgrade
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pbw04kiwi74x38qwhkgcsprf9awgbb7l-cargo-edit-0.3.0/bin
patching script interpreter paths in /nix/store/pbw04kiwi74x38qwhkgcsprf9awgbb7l-cargo-edit-0.3.0
checking for references to /build in /nix/store/pbw04kiwi74x38qwhkgcsprf9awgbb7l-cargo-edit-0.3.0...
/nix/store/pbw04kiwi74x38qwhkgcsprf9awgbb7l-cargo-edit-0.3.0
```
