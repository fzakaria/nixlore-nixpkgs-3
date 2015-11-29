From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: gstreamer doesn't work.
Date: Sun, 29 Nov 2015 17:01:03 +0000
Message-ID: <11328.c160432119@nixpkgs.nixlore.dev>
In-Reply-To: <11328@nixpkgs.nixlore.dev>
References: <11328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11328#issuecomment-160432119
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think [jumanji](https://github.com/NixOS/nixpkgs/blob/788800e437c4a0a25d95e217540bded68804b25e/pkgs/applications/networking/browsers/jumanji/default.nix), another vim-like browser, has the same problem.
Even after enabling web plugins it still downloads the media while it should stream them instead.
