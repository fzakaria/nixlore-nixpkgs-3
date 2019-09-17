From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdl2-config: command not found
Date: Tue, 17 Sep 2019 23:16:44 +0000
Message-ID: <58177.c532437738@nixpkgs.nixlore.dev>
In-Reply-To: <58177@nixpkgs.nixlore.dev>
References: <58177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58177#issuecomment-532437738
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't install libraries through nix-env or systemPackages, use nix-shell instead. See https://nixos.wiki/wiki/FAQ/Libraries for details.
