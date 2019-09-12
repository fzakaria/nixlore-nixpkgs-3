From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blueman shows a cryptic warning on startup (xfce)
Date: Thu, 12 Sep 2019 15:51:53 +0000
Message-ID: <68591.c530889019@nixpkgs.nixlore.dev>
In-Reply-To: <68591@nixpkgs.nixlore.dev>
References: <68591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68591#issuecomment-530889019
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gregor-alexandru The module just got added recently 
* https://github.com/NixOS/nixpkgs/commit/1ced2702584da2f8dc558dea9861c3f75efea818

Without using ^ it isn't configured for the systemd services that it has.

It's likely you nixpkgs doesn't have that commit.
