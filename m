From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion package doesn't work on (non-NixOS) Linuxes
Date: Sun, 05 Aug 2018 19:47:37 +0000
Message-ID: <44434.c410543293@nixpkgs.nixlore.dev>
In-Reply-To: <44434@nixpkgs.nixlore.dev>
References: <44434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44434#issuecomment-410543293
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is not output for any of the previous **if I don't first source** `$HOME/.nix-profile/etc/profile.d/bash_completion.sh` – and I'm also correctly sourcing the current shell whenever I make any change(s) in `$HOME/.bashrc`.

I don't have a `$HOME/.local/share/bash-completion/../../`, but strangely enough (for me) I do have a `/usr/share/bash-completion/completions/` – I didn't noticed it before. I'm sure I've never installed (directly) `bash-completion-x.y-z` using Pacman and I don't have that package currently installed:

```shell
[gorre@uplink ~]$ sudo pacman -Q bash-completion
error: package 'bash-completion' was not found
```
