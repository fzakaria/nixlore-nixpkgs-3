From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.7.1 -> 0.8.0, install shell completions
Date: Tue, 13 Feb 2018 09:41:06 +0000
Message-ID: <34888.c365208028@nixpkgs.nixlore.dev>
In-Reply-To: <34888@nixpkgs.nixlore.dev>
References: <34888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34888#issuecomment-365208028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34888&attempt_id=c6acbe69-5cbb-43ba-8957-d2279fa7a4f6)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/.fingerprint'
cp: -r not specified; omitting directory 'target/release/incremental'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
cp: missing destination file operand after '/nix/store/dbpfpjx44p4g9dbw6wqzcdpsa4ac1w4w-ripgrep-0.8.0/man/man1/'
Try 'cp --help' for more information.
builder for ‘/nix/store/6sp2846z16mzyr36asf462k8wkbyjjdk-ripgrep-0.8.0.drv’ failed with exit code 1
error: build of ‘/nix/store/6sp2846z16mzyr36asf462k8wkbyjjdk-ripgrep-0.8.0.drv’ failed
```
