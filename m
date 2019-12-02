From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: use hiPrio (fix #71300)
Date: Mon, 02 Dec 2019 11:23:51 +0000
Message-ID: <74358.c560354781@nixpkgs.nixlore.dev>
In-Reply-To: <74358@nixpkgs.nixlore.dev>
References: <74358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74358#issuecomment-560354781
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NilsIrl could you retest before I merge please ?

Doesn't fix the problem for me

```bash
$ ls -Al /run/current-system/sw/share/terminfo/a/alacritty
lrwxrwxrwx 1 root root 91 Jan  1  1970 /run/current-system/sw/share/terminfo/a/alacritty -> /nix/store/yfpiz0n3dykir9r2skbxlvcard9xp275-ncurses-6.1-20190112/share/terminfo/a/alacritty
```
