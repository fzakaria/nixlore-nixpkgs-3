From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot after upgrade and *none* of the 15 other versions work either
Date: Sat, 14 May 2016 21:18:30 +0000
Message-ID: <14789.c219252109@nixpkgs.nixlore.dev>
In-Reply-To: <14789@nixpkgs.nixlore.dev>
References: <14789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14789#issuecomment-219252109
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar: Yes I did! Spot on! (Thank you!)

I had completely forgotten about that. I was working on a proprietary package and had temporarily writeable nix store as a way to investigate what files the package wanted to write to (it was segfaulting on startup). Not a good idea in retrospect. But on the other hand, WHY ON EARTH did nixos-rebuild break like that?
