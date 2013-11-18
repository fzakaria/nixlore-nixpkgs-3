From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Use propagatedUserEnvPkgs?
Date: Mon, 18 Nov 2013 18:45:16 +0000
Message-ID: <1230.c28725530@nixpkgs.nixlore.dev>
In-Reply-To: <1230@nixpkgs.nixlore.dev>
References: <1230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1230#issuecomment-28725530
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: the behavior **has** changed recently. I use this for XMonad, too. Now it's unusable -- ghci -v shows things like

```
package xmonad-contrib-0.11.2-09669bf3fdc05c1c25061d671f0f8196 is unusable due to missing or recursive dependencies:
  X11-1.6.1.1-d39e13ed775eb7751e19696ca7bca0c3 X11-xft-0.3.1-5bebcc59cf33dad856b04fe44e366e9e extensible-exceptions-0.1.1.4-255a395b3b026cb94b23754e1c372785
```
