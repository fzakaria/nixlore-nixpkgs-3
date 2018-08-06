From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Mon, 06 Aug 2018 23:35:50 +0000
Message-ID: <44515.c410885752@nixpkgs.nixlore.dev>
In-Reply-To: <44515@nixpkgs.nixlore.dev>
References: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515#issuecomment-410885752
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed.
In this case however I'm driving Meson very differently from how the 'meson' derivation does, so not much choice.

I'm much obliged you took the time to walk through this with me.
Not only do I have a much better understanding of Nix, but I feel this is a sufficiently well documented thread for anyone who runs into similar problems in the future 💯
