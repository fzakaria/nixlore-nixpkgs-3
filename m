From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Haskell bash completion
Date: Tue, 10 Jul 2018 09:28:16 +0000
Message-ID: <42657.c403760074@nixpkgs.nixlore.dev>
In-Reply-To: <42657@nixpkgs.nixlore.dev>
References: <42657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42657#issuecomment-403760074
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### to do

- [x] function rename
- [x] install for zsh
- [x] successful test with zsh
- [x] install for fish
- [ ] successful test with fish
- [ ] make cross-compilation not fail

### fish

For fish I could use some help. It doesn't pick up the completion from `~/.nix-profile`. I've tried to configure fish but didn't get it to work.

### cross compilation

The fish and zsh completions are 'adapters' that use optparse's `--bash-`* flags. They may be hacky and therefore subject to change.
