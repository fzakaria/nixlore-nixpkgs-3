From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libre: 0.5.7 -> 0.5.8
Date: Tue, 24 Apr 2018 19:08:44 +0000
Message-ID: <39419.c384046085@nixpkgs.nixlore.dev>
In-Reply-To: <39419@nixpkgs.nixlore.dev>
References: <39419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39419#issuecomment-384046085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39419&attempt_id=72c27b23-cb05-4f45-8a7f-481a43a28021)

Attempted: libre

Partial log (click to expand)
```
install -m 0644 libre.pc /nix/store/l5f83yvg785yashmcnczcj9j1xv40bhg-libre-0.5.8/lib/pkgconfig
install -m 0644 mk/re.mk /nix/store/l5f83yvg785yashmcnczcj9j1xv40bhg-libre-0.5.8/share/re
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l5f83yvg785yashmcnczcj9j1xv40bhg-libre-0.5.8
shrinking /nix/store/l5f83yvg785yashmcnczcj9j1xv40bhg-libre-0.5.8/lib/libre.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l5f83yvg785yashmcnczcj9j1xv40bhg-libre-0.5.8/lib
patching script interpreter paths in /nix/store/l5f83yvg785yashmcnczcj9j1xv40bhg-libre-0.5.8
checking for references to /build in /nix/store/l5f83yvg785yashmcnczcj9j1xv40bhg-libre-0.5.8...
/nix/store/l5f83yvg785yashmcnczcj9j1xv40bhg-libre-0.5.8
```
