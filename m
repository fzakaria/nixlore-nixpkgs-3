From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zeal: startup = segfault
Date: Wed, 23 Dec 2015 12:50:31 +0000
Message-ID: <10891.c166888736@nixpkgs.nixlore.dev>
In-Reply-To: <10891@nixpkgs.nixlore.dev>
References: <10891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10891#issuecomment-166888736
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening this because zeal segfaults again.

```
$ nix-shell -p zeal --run zeal
/run/user/1000/nix-shell.fHgdoF/rc: Zeile 1:  4450 Segmentation fault      zeal
```

On unstable at 

```
$ nixos-version
16.03pre73316.93d8671 (Emu)
```
