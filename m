From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Thu, 24 May 2018 08:51:43 +0000
Message-ID: <41009.c391639470@nixpkgs.nixlore.dev>
In-Reply-To: <41009@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#issuecomment-391639470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41009&attempt_id=4cac6085-3279-4379-adb7-3b2cc57aa4f4)

Attempted: okteta

The following builds were skipped because they don't evaluate on aarch64-linux: atlassian-cli, renoise

Partial log (click to expand)
```
shrinking /nix/store/maf8w4gddbcaq4qmx415x58ssf0s0h39-okteta-17.12.3/lib/libkasten3controllers.so.0.3.0
shrinking /nix/store/maf8w4gddbcaq4qmx415x58ssf0s0h39-okteta-17.12.3/lib/libkasten3gui.so.0.3.0
shrinking /nix/store/maf8w4gddbcaq4qmx415x58ssf0s0h39-okteta-17.12.3/lib/libkasten3core.so.0.3.0
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/maf8w4gddbcaq4qmx415x58ssf0s0h39-okteta-17.12.3/lib  /nix/store/maf8w4gddbcaq4qmx415x58ssf0s0h39-okteta-17.12.3/bin
patching script interpreter paths in /nix/store/maf8w4gddbcaq4qmx415x58ssf0s0h39-okteta-17.12.3
/nix/store/maf8w4gddbcaq4qmx415x58ssf0s0h39-okteta-17.12.3/bin/struct2osd: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/maf8w4gddbcaq4qmx415x58ssf0s0h39-okteta-17.12.3...
postPatchMkspecs
postPatchMkspecs
```
