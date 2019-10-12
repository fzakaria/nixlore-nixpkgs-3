From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtstyleplugin-kvantum: use wrapQtAppsHook
Date: Sat, 12 Oct 2019 22:10:28 +0000
Message-ID: <66551.c541365502@nixpkgs.nixlore.dev>
In-Reply-To: <66551@nixpkgs.nixlore.dev>
References: <66551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66551#issuecomment-541365502
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backported in a465b1fa808d40d058f82261753d064678f14671 and c1090cc3e4461578d9190c22d4ebd25974d74f83. This was needed for the `wrapQtAppsHook` fixes.

Though a heads up: not using the custom deriver will break if https://github.com/NixOS/nixpkgs/pull/70691 is merged.
