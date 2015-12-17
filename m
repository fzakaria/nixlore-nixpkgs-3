From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash patch 42 sha checksum is wrong
Date: Thu, 17 Dec 2015 19:36:08 +0000
Message-ID: <11793.c165558365@nixpkgs.nixlore.dev>
In-Reply-To: <11793@nixpkgs.nixlore.dev>
References: <11793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11793#issuecomment-165558365
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this problem on Darwin master, nixos-unstable, etc. Also, your checking command gives me this:

```
nix-build -A bash.patches.41 --check
these derivations will be built:
  /nix/store/q87s5jf63rqs1a3vcz8g5zq043ngimxr-bash43-042.drv
error: some outputs of ‘/nix/store/q87s5jf63rqs1a3vcz8g5zq043ngimxr-bash43-042.drv’ are not valid, so checking is not possible
```
