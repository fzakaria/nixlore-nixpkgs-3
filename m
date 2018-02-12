From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.7.1 -> 0.8.0, install shell completions
Date: Mon, 12 Feb 2018 12:56:49 +0000
Message-ID: <34888.c364915046@nixpkgs.nixlore.dev>
In-Reply-To: <34888@nixpkgs.nixlore.dev>
References: <34888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34888#issuecomment-364915046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34888&attempt_id=1756bbbb-1c66-4704-a648-f30923e49213)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/.fingerprint'
cp: -r not specified; omitting directory 'target/release/incremental'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
cp: missing destination file operand after '/nix/store/i4igandv5pizi8n8h62pcv62bp6g45za-ripgrep-0.8.0/man/man1/'
Try 'cp --help' for more information.
builder for ‘/nix/store/nmww0mc3yqqc9n4ivywhp4rb7d9s2jgp-ripgrep-0.8.0.drv’ failed with exit code 1
error: build of ‘/nix/store/nmww0mc3yqqc9n4ivywhp4rb7d9s2jgp-ripgrep-0.8.0.drv’ failed
```
