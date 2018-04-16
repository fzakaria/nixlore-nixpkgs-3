From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: fix gnupg dependency issue
Date: Mon, 16 Apr 2018 15:11:26 +0000
Message-ID: <39009.c381639524@nixpkgs.nixlore.dev>
In-Reply-To: <39009@nixpkgs.nixlore.dev>
References: <39009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39009#issuecomment-381639524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39009&attempt_id=fff20b74-bdd3-4a00-8162-0e4e739447bf)

Attempted: browserpass

Partial log (click to expand)
```
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9dpic1xi7zr2wvv0r3yh0d38d68rar0f-browserpass-2.0.18-bin/lib  /nix/store/9dpic1xi7zr2wvv0r3yh0d38d68rar0f-browserpass-2.0.18-bin/bin
patching script interpreter paths in /nix/store/9dpic1xi7zr2wvv0r3yh0d38d68rar0f-browserpass-2.0.18-bin
checking for references to /build in /nix/store/9dpic1xi7zr2wvv0r3yh0d38d68rar0f-browserpass-2.0.18-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/n3wa8m8ym0m01frnr7cil76ksx3xf0j9-browserpass-2.0.18
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/n3wa8m8ym0m01frnr7cil76ksx3xf0j9-browserpass-2.0.18
/nix/store/n3wa8m8ym0m01frnr7cil76ksx3xf0j9-browserpass-2.0.18/share/go/src/github.com/dannyvankooten/browserpass/install.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/n3wa8m8ym0m01frnr7cil76ksx3xf0j9-browserpass-2.0.18...
/nix/store/9dpic1xi7zr2wvv0r3yh0d38d68rar0f-browserpass-2.0.18-bin
```
