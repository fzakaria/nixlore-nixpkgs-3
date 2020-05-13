From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.pcmanfm-qt: fix default wallpaper
Date: Wed, 13 May 2020 11:51:45 +0000
Message-ID: <87623.c627931478@nixpkgs.nixlore.dev>
In-Reply-To: <87623@nixpkgs.nixlore.dev>
References: <87623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87623#issuecomment-627931478
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, setting a branded wallpaper is an opinionated decision.
The current default points at a non-existent wallpaper, sets a black background. Together with the default panel background, this is a bad UX.
Fixing the wallpaper is easy and a quick win, while the panel/theme issue linger around for some more time, I suspect.
Regarding the branded wallpaper, I was inspired by https://github.com/NixOS/nixpkgs/pull/86163 but I favour the blue wallpaper.
