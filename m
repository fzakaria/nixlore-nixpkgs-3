From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: configuration ignored with emacs26
Date: Wed, 11 Sep 2019 22:45:11 +0000
Message-ID: <68350.c530594836@nixpkgs.nixlore.dev>
In-Reply-To: <68350@nixpkgs.nixlore.dev>
References: <68350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68350#issuecomment-530594836
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exact version of emacs are you using? I'm using 26.3, and the ~/.emacs.d/init.el file seems to be loading fine for me.

```shell
readlink -f $(which emacs)
/nix/store/jwyvrzjzzc99aihm0r7gjx4vh0dqrfmz-emacs-26.3/bin/emacs-26.3
```
