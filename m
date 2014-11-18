From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: make a wrapper
Date: Tue, 18 Nov 2014 21:29:58 +0000
Message-ID: <5025.c63548493@nixpkgs.nixlore.dev>
In-Reply-To: <5025@nixpkgs.nixlore.dev>
References: <5025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5025#issuecomment-63548493
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant, `xmonad-wrapper` would get `xmonad` and needed packages as arguments, so user could just use `packageOverrides` to get the right wrapper and don't use nixos configuration for that at all. So if we can break things I can simplify nixos module a lot.
