From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugin "LanguageClient-neovim" seems to miss dependencies
Date: Mon, 12 Mar 2018 12:45:24 +0000
Message-ID: <33391.c372297223@nixpkgs.nixlore.dev>
In-Reply-To: <33391@nixpkgs.nixlore.dev>
References: <33391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33391#issuecomment-372297223
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above fails:

```
unpacking source archive /nix/store/9ljssglw74jabzzsqsl3lim4d5jgh4ya-empty
source root is empty
/nix/store/15kgcm8hnd99p7plqzx7p4lcr2jni4df-set-source-date-epoch-to-latest.sh: line 13: [: : integer expression expected
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
install flags: install
make: *** No rule to make target 'install'.  Stop.
builder for '/nix/store/6i35g99m9550ybfvibm7r1fa4x8lk1pd-vim.drv' failed with exit code 2
error: build of '/nix/store/6i35g99m9550ybfvibm7r1fa4x8lk1pd-vim.drv' failed
```

With master at 669cbb63d089917c089b17a8bd39791375782e26
