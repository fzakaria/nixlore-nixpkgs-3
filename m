From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: 2015-07-24 -> 2.1.5965 (closes #68123)
Date: Fri, 06 Sep 2019 08:17:41 +0000
Message-ID: <68175.c528759905@nixpkgs.nixlore.dev>
In-Reply-To: <68175@nixpkgs.nixlore.dev>
References: <68175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68175#issuecomment-528759905
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To use the tar.gz url, since there's only a single icon (that probably won't ever change), we can just embed it as nixpkgs/pkgs/games/minecraft/minecraft-launcher.svg, and for the desktop item we can use `makeDesktopItem`.
