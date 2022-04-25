From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chili sddm theme
Date: Mon, 25 Apr 2022 21:17:28 +0000
Message-ID: <59016.c1109049581@nixpkgs.nixlore.dev>
In-Reply-To: <59016@nixpkgs.nixlore.dev>
References: <59016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59016#issuecomment-1109049581
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm gonna close this since it's bitrotted and upstream hasn't made any updates anymore either. Reading the comments this may still work fine though, so: if someone wants to pick this up, they're free to do it.

It doesn't feel like the original author is still willing to get this in, but please reopen or resubmit if so.

```
error: attribute 'lib' missing

       at /home/rick/.cache/nixpkgs-review/pr-59016/nixpkgs/pkgs/data/themes/chili/chili.nix:21:15:

           20|
           21|   meta = with stdenv.lib; {
             |               ^
           22|     license = licenses.gpl3;
(use '--show-trace' to show detailed location information)
```
