From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing nixos.tests.gnome3 tests block channel update
Date: Sat, 09 Jun 2018 17:45:19 +0000
Message-ID: <41616.c395986852@nixpkgs.nixlore.dev>
In-Reply-To: <41616@nixpkgs.nixlore.dev>
References: <41616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41616#issuecomment-395986852
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest hydra eval still shows [gnome3.gnome-keyring](https://hydra.nixos.org/eval/1462313?filter=gnome3.gnome-keyring.x86_64-linux)  as "timed out"  but the build outputs (same hash) are available on `cache.nixos.org` when I install it locally. Do  ofborg builders feed the cache, too?
Anyway, I guess we need someone with access rights to restart the hydra build.
