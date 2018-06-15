From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: init
Date: Fri, 15 Jun 2018 09:05:00 +0000
Message-ID: <41762.c397560471@nixpkgs.nixlore.dev>
In-Reply-To: <41762@nixpkgs.nixlore.dev>
References: <41762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41762#issuecomment-397560471
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also switched from extracting to a `mktemp` dir, to extracting into `$XDG_CACHE_HOME/appimage-run/<sha256 of appimage>`. Opinions?
