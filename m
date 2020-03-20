From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.rope: disable for Python>=3.8
Date: Fri, 20 Mar 2020 17:10:46 +0000
Message-ID: <83009.c601813245@nixpkgs.nixlore.dev>
In-Reply-To: <83009@nixpkgs.nixlore.dev>
References: <83009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83009#issuecomment-601813245
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it's as at [0.16 now](https://github.com/python-rope/rope/releases). Why not update?
> 
> Result of `nixpkgs-review pr 83009` [1](https://github.com/Mic92/nixpkgs-review)
> 9 package marked as broken and skipped:

@wd15 I can do that as well but the motivation for this is backporting to 20.03 so I figured a separate commit might be more efficient.
