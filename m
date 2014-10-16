From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx not detecting the fcitx-anthy plugin
Date: Thu, 16 Oct 2014 05:41:06 +0000
Message-ID: <4550.c59316494@nixpkgs.nixlore.dev>
In-Reply-To: <4550@nixpkgs.nixlore.dev>
References: <4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4550#issuecomment-59316494
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, for now you have to set `FCITXDIR` to the dir contains both fcitx and fcitx-anthy.

```
$ nix-env -i fcitx fcitx-anthy
$ FCITXDIR=$HOME/.nix-profile fcitx -D
```
