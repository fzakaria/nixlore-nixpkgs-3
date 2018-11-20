From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 16:27:32 +0000
Message-ID: <50835.c440336187@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440336187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=a303d2ad-5154-4871-a8d2-bb514d2d5436)

Attempted: direnv

Partial log (click to expand)
```
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/97x0mffwj0qm5bmzmzaknv87rml8qpfm-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/97x0mffwj0qm5bmzmzaknv87rml8qpfm-direnv-2.17.0-bin
checking for references to /build in /nix/store/97x0mffwj0qm5bmzmzaknv87rml8qpfm-direnv-2.17.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/6qwkhb67sxjac1xp4idqh02q505970ac-direnv-2.17.0
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6qwkhb67sxjac1xp4idqh02q505970ac-direnv-2.17.0
checking for references to /build in /nix/store/6qwkhb67sxjac1xp4idqh02q505970ac-direnv-2.17.0...
/nix/store/97x0mffwj0qm5bmzmzaknv87rml8qpfm-direnv-2.17.0-bin
```
