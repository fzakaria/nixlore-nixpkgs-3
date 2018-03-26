From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jfbview: 0.5.4 -> 0.5.5
Date: Mon, 26 Mar 2018 00:32:46 +0000
Message-ID: <37654.c376016688@nixpkgs.nixlore.dev>
In-Reply-To: <37654@nixpkgs.nixlore.dev>
References: <37654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37654#issuecomment-376016688
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37654&attempt_id=9dfaf26b-6eec-4497-884d-e4d35fce508e)

Attempted: jfbview

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/76za7m39a4rm5023zsh61vc9xvdv1h9w-jfbview-0.5.5
shrinking /nix/store/76za7m39a4rm5023zsh61vc9xvdv1h9w-jfbview-0.5.5/bin/jfbview
shrinking /nix/store/76za7m39a4rm5023zsh61vc9xvdv1h9w-jfbview-0.5.5/bin/jpdfcat
shrinking /nix/store/76za7m39a4rm5023zsh61vc9xvdv1h9w-jfbview-0.5.5/bin/jpdfgrep
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/76za7m39a4rm5023zsh61vc9xvdv1h9w-jfbview-0.5.5/bin
patching script interpreter paths in /nix/store/76za7m39a4rm5023zsh61vc9xvdv1h9w-jfbview-0.5.5
checking for references to /build in /nix/store/76za7m39a4rm5023zsh61vc9xvdv1h9w-jfbview-0.5.5...
/nix/store/76za7m39a4rm5023zsh61vc9xvdv1h9w-jfbview-0.5.5
```
