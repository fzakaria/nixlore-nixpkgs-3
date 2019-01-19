From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uboot: add RockPro64 support, fix Rock64 build, misc related changes
Date: Sat, 19 Jan 2019 02:18:26 +0000
Message-ID: <53170.c455740937@nixpkgs.nixlore.dev>
In-Reply-To: <53170@nixpkgs.nixlore.dev>
References: <53170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53170#issuecomment-455740937
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made `ubootRock64` and `ubootRockPro64` use dtc 1.4.5. This requires some kind of ugly code but I don't see a better way of doing it.
