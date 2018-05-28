From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix derivation names
Date: Mon, 28 May 2018 03:02:28 +0000
Message-ID: <41162.c392406854@nixpkgs.nixlore.dev>
In-Reply-To: <41162@nixpkgs.nixlore.dev>
References: <41162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41162#issuecomment-392406854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41162&attempt_id=c24595a8-6ba0-4334-8a09-3340d0f0ddf3)

Attempted: neovim-remote

The following builds were skipped because they don't evaluate on x86_64-darwin: altcoins.mist, infamousPlugins, swh-lv2, manuskript

Partial log (click to expand)
```
writing top-level names to neovim_remote.egg-info/top_level.txt
reading manifest file 'neovim_remote.egg-info/SOURCES.txt'
writing manifest file 'neovim_remote.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/w3674pv58aq28qck88n0saigc5id8xy7-python3.6-neovim-remote-1.8.6
```
