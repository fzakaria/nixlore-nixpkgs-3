From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickserve: init at 2018
Date: Mon, 08 Oct 2018 23:27:48 +0000
Message-ID: <48083.c428010834@nixpkgs.nixlore.dev>
In-Reply-To: <48083@nixpkgs.nixlore.dev>
References: <48083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48083#issuecomment-428010834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48083&attempt_id=b22fd9e2-1165-4d1d-a94d-17454698ef86)

Attempted: quickserve

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fx56l26qnzzqbjn0a8vinzd95d09450b-python3.6-threaded_servers/lib
patching script interpreter paths in /nix/store/fx56l26qnzzqbjn0a8vinzd95d09450b-python3.6-threaded_servers
building '/nix/store/y51y8nfjyg8a11jxp018lljz2fylixif-python3-3.6.6-env.drv'...
created 238 symlinks in user environment
building '/nix/store/k1rbwhq93p0rjxikn3aclnzxmlyh5jmz-quickserve.drv'...
building '/nix/store/mn6wpwjrkxbrk3kdcv407z6sm4ic201a-quickserve.drv'...
building
/nix/store/gn66nhx6naif0vlzxcc0d7zc9fqff365-quickserve
```
