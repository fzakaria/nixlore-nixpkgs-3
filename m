From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ripgrep package
Date: Fri, 23 Sep 2016 22:54:26 +0000
Message-ID: <18894.c249320854@nixpkgs.nixlore.dev>
In-Reply-To: <18894@nixpkgs.nixlore.dev>
References: <18894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18894#issuecomment-249320854
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build for me on master:

```
building path(s) ‘/nix/store/h8j0h5kckhzv7x2y74c6v06drq7ny732-ripgrep-0.1.17-fetch’
unpacking sources
unpacking source archive /nix/store/qymzqzb8p45zbq35f9x26qs3s0vs3v3l-ripgrep-0.1.17-src
source root is ripgrep-0.1.17-src
installing
Fetching /tmp/nix-build-ripgrep-0.1.17-fetch.drv-0/ripgrep-0.1.17-src to /nix/store/h8j0h5kckhzv7x2y74c6v06drq7ny732-ripgrep-0.1.17-fetch
Using rust registry from /nix/store/w562a9jjm8mx5bykb5gfchxazkznbr5v-rustRegistry-2016-09-20-cf9c8cc
    Updating registry `file:///nix/store/w562a9jjm8mx5bykb5gfchxazkznbr5v-rustRegistry-2016-09-20-cf9c8cc`
error: no matching package named `docopt` found (required by `ripgrep`)
location searched: registry file:///nix/store/w562a9jjm8mx5bykb5gfchxazkznbr5v-rustRegistry-2016-09-20-cf9c8cc
version required: = 0.6.84
versions found: 0.6.83, 0.6.82, 0.6.81, ...
builder for ‘/nix/store/jxjhl4zdl45wml3zpqi1b806kkd0bz7s-ripgrep-0.1.17-fetch.drv’ failed with exit code 101
cannot build derivation ‘/nix/store/9kzp1laab52v0wd6jlas13rn0s04m81z-ripgrep-0.1.17.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/9kzp1laab52v0wd6jlas13rn0s04m81z-ripgrep-0.1.17.drv’ failed
```
