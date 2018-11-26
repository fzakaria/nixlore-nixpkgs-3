From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubicorn: init at 4c7f3623
Date: Mon, 26 Nov 2018 18:28:15 +0000
Message-ID: <49194.c441745823@nixpkgs.nixlore.dev>
In-Reply-To: <49194@nixpkgs.nixlore.dev>
References: <49194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49194#issuecomment-441745823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49194&attempt_id=76f14df5-0b5c-4ceb-a000-8c41b0956a23)

Attempted: kubicorn

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xyyg28pc2l46yq12jq50d8212g81m3n0-kubicorn-2018-10-13-4c7f362-bin
shrinking /nix/store/xyyg28pc2l46yq12jq50d8212g81m3n0-kubicorn-2018-10-13-4c7f362-bin/bin/kubicorn
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xyyg28pc2l46yq12jq50d8212g81m3n0-kubicorn-2018-10-13-4c7f362-bin/bin
patching script interpreter paths in /nix/store/xyyg28pc2l46yq12jq50d8212g81m3n0-kubicorn-2018-10-13-4c7f362-bin
checking for references to /build in /nix/store/xyyg28pc2l46yq12jq50d8212g81m3n0-kubicorn-2018-10-13-4c7f362-bin...
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
/nix/store/xyyg28pc2l46yq12jq50d8212g81m3n0-kubicorn-2018-10-13-4c7f362-bin
```
