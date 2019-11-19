From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5{9,11,12}: better pulseaudio 13 fix, unbreak qt59
Date: Tue, 19 Nov 2019 18:09:03 +0000
Message-ID: <73773.c555634844@nixpkgs.nixlore.dev>
In-Reply-To: <73773@nixpkgs.nixlore.dev>
References: <73773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73773#issuecomment-555634844
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On staging it appears we've dropped qt59 and qt511,
and actually qt511.qtwebengine.src 404's for me
(but I was able to test using cached copy).

> Not sure what that means for these fixes or how/where
they should be sent..

Wouldn't that just make unnecessary conflicts with staging to fix 5.11 and 5.9 when they're removed?
They're not used for anything, so I think we'd just need the fix for 5.12.

###### Note: I fetched the patch from archlinux when we updated to pulseaudio 13
