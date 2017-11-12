From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine update
Date: Sun, 12 Nov 2017 21:57:25 +0000
Message-ID: <30125.c343771394@nixpkgs.nixlore.dev>
In-Reply-To: <30125@nixpkgs.nixlore.dev>
References: <30125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30125#issuecomment-343771394
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could someone cherry pick `wine: replace samba3 with samba4` into nixos-17.09. Without it, the `wineStaging` package is not even building on hydra.
