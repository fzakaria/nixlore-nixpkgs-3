From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Carnix: 0.6 -> 0.7
Date: Thu, 19 Apr 2018 17:09:11 +0000
Message-ID: <39003.c382811288@nixpkgs.nixlore.dev>
In-Reply-To: <39003@nixpkgs.nixlore.dev>
References: <39003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39003#issuecomment-382811288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39003&attempt_id=0bc4ebb4-929d-4264-84c7-2408922cb1ed)

Attempted: carnix

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qgyncq3aaj7jqgpd1sg1b8drk4i1xfwx-rust_carnix-0.7.2
shrinking /nix/store/qgyncq3aaj7jqgpd1sg1b8drk4i1xfwx-rust_carnix-0.7.2/bin/carnix
shrinking /nix/store/qgyncq3aaj7jqgpd1sg1b8drk4i1xfwx-rust_carnix-0.7.2/bin/cargo-generate-nixfile
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qgyncq3aaj7jqgpd1sg1b8drk4i1xfwx-rust_carnix-0.7.2/lib  /nix/store/qgyncq3aaj7jqgpd1sg1b8drk4i1xfwx-rust_carnix-0.7.2/bin
patching script interpreter paths in /nix/store/qgyncq3aaj7jqgpd1sg1b8drk4i1xfwx-rust_carnix-0.7.2
checking for references to /build in /nix/store/qgyncq3aaj7jqgpd1sg1b8drk4i1xfwx-rust_carnix-0.7.2...
/nix/store/qgyncq3aaj7jqgpd1sg1b8drk4i1xfwx-rust_carnix-0.7.2
```
