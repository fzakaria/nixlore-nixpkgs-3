From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaarli: 0.9.5 -> 0.9.6
Date: Wed, 28 Mar 2018 06:57:44 +0000
Message-ID: <37967.c376782060@nixpkgs.nixlore.dev>
In-Reply-To: <37967@nixpkgs.nixlore.dev>
References: <37967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37967#issuecomment-376782060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37967&attempt_id=a6b28732-8e63-4a4d-bb99-42e160b83808)

Attempted: shaarli

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4asag0l86pv5s0klsgh61zga9ih1sllq-shaarli-0.9.6
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/4asag0l86pv5s0klsgh61zga9ih1sllq-shaarli-0.9.6
checking for references to /tmp/nix-build-shaarli-0.9.6.drv-0 in /nix/store/4asag0l86pv5s0klsgh61zga9ih1sllq-shaarli-0.9.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/ki9vf8k3pdz1g6arzv209418z671igqi-shaarli-0.9.6-doc
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ki9vf8k3pdz1g6arzv209418z671igqi-shaarli-0.9.6-doc
checking for references to /tmp/nix-build-shaarli-0.9.6.drv-0 in /nix/store/ki9vf8k3pdz1g6arzv209418z671igqi-shaarli-0.9.6-doc...
/nix/store/4asag0l86pv5s0klsgh61zga9ih1sllq-shaarli-0.9.6
```
