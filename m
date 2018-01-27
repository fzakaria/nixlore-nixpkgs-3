From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideAttrs and overlays don't play well together (overrides get invoked twice)
Date: Sat, 27 Jan 2018 02:14:18 +0000
Message-ID: <34086.c360952056@nixpkgs.nixlore.dev>
In-Reply-To: <34086@nixpkgs.nixlore.dev>
References: <34086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34086#issuecomment-360952056
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp What old  version of nixpkgs do you have that doesn't exhibit this issue?  I tried all the way back to 17.03-beta\~1836 without find anything (using the `overlay = ...` option get around the change to *~/.config/nixpkgs* without).  Before then I can't get overlays to work at all.  With a working commit version it would be pretty trivial to `git bisect` it.  Thanks!
