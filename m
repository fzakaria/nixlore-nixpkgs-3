From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-edit: 0.2.0 -> 0.3.0
Date: Tue, 11 Sep 2018 20:12:13 +0000
Message-ID: <46100.c420409117@nixpkgs.nixlore.dev>
In-Reply-To: <46100@nixpkgs.nixlore.dev>
References: <46100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46100#issuecomment-420409117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46100&attempt_id=18c69cd4-75dc-4771-9769-fb91892cb243)

Attempted: cargo-edit

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qamg4m7z4zsylsjkjxwdxm95y7vjwng1-cargo-edit-0.3.0
shrinking /nix/store/qamg4m7z4zsylsjkjxwdxm95y7vjwng1-cargo-edit-0.3.0/bin/cargo-upgrade
shrinking /nix/store/qamg4m7z4zsylsjkjxwdxm95y7vjwng1-cargo-edit-0.3.0/bin/cargo-rm
shrinking /nix/store/qamg4m7z4zsylsjkjxwdxm95y7vjwng1-cargo-edit-0.3.0/bin/cargo-add
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qamg4m7z4zsylsjkjxwdxm95y7vjwng1-cargo-edit-0.3.0/bin
patching script interpreter paths in /nix/store/qamg4m7z4zsylsjkjxwdxm95y7vjwng1-cargo-edit-0.3.0
checking for references to /build in /nix/store/qamg4m7z4zsylsjkjxwdxm95y7vjwng1-cargo-edit-0.3.0...
/nix/store/qamg4m7z4zsylsjkjxwdxm95y7vjwng1-cargo-edit-0.3.0
```
