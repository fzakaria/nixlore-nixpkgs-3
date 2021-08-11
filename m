From: "bobhenkel" <bobhenkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-collect-garbage -d" should also cleanup boot entries
Date: Wed, 11 Aug 2021 22:21:15 +0000
Message-ID: <3542.c897200249@nixpkgs.nixlore.dev>
In-Reply-To: <3542@nixpkgs.nixlore.dev>
References: <3542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3542#issuecomment-897200249
X-GitHub-Login: bobhenkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on VERSION="21.05.2428.2d6ab6c6b92 (Okapi)" and had 105 generations built up and showing in the boot loader, was driving me crazy. Nothing else would get rid of those entries using all the things everyone said would take care of it. However following the directions @Skyfold  provided did work. Thank you!  Why doesn't garbage collecting take care of this?  Did I miss the method that works in some doc some where?  I'm pretty new to NixOS and this was very confusing, considering all the great commands/tools NixOS has to manage garbage.
