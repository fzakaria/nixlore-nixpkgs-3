From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: RuneScape NXT Client (runescape-launcher)
Date: Wed, 01 Nov 2017 07:25:32 +0000
Message-ID: <30582.c341016865@nixpkgs.nixlore.dev>
In-Reply-To: <30582@nixpkgs.nixlore.dev>
References: <30582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30582#issuecomment-341016865
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @fusion809, I've sent a PR with runescape-launcher, should hit Nixpkgs soon. For the time being, here is an archive: [runescape-launcher.tar.gz](https://github.com/NixOS/nixpkgs/files/1433380/runescape-launcher.tar.gz). Unpack it, `cd` into it and run `nix-build`. You should have the game at `result/`.
