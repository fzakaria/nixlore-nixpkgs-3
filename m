From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE App Launcher not showing installed apps
Date: Fri, 22 Feb 2019 03:07:31 +0000
Message-ID: <56176.c466257262@nixpkgs.nixlore.dev>
In-Reply-To: <56176@nixpkgs.nixlore.dev>
References: <56176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56176#issuecomment-466257262
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see https://github.com/NixOS/nixpkgs/issues/20776#issuecomment-465930850

Try invalidating the cache by removing `$HOME/.cache/ksycoca5_*`. I don't think this is an issue on master.
