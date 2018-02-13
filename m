From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.7.1 -> 0.8.0, install shell completions
Date: Tue, 13 Feb 2018 09:41:02 +0000
Message-ID: <34888.c365208006@nixpkgs.nixlore.dev>
In-Reply-To: <34888@nixpkgs.nixlore.dev>
References: <34888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34888#issuecomment-365208006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34888&attempt_id=af8afbec-1bcb-48c8-a488-2030016ddcea)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/build'
post-installation fixup
moving /nix/store/k2cbdg2p6ba9gwr32kr1a1xgigvna562-ripgrep-0.8.0/man to /nix/store/k2cbdg2p6ba9gwr32kr1a1xgigvna562-ripgrep-0.8.0/share/man
gzipping man pages under /nix/store/k2cbdg2p6ba9gwr32kr1a1xgigvna562-ripgrep-0.8.0/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k2cbdg2p6ba9gwr32kr1a1xgigvna562-ripgrep-0.8.0/bin
patching script interpreter paths in /nix/store/k2cbdg2p6ba9gwr32kr1a1xgigvna562-ripgrep-0.8.0
/nix/store/k2cbdg2p6ba9gwr32kr1a1xgigvna562-ripgrep-0.8.0
```
