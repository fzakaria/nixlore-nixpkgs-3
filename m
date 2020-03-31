From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation.nixos.enable: Default to false
Date: Tue, 31 Mar 2020 12:27:17 +0000
Message-ID: <83871.c606595176@nixpkgs.nixlore.dev>
In-Reply-To: <83871@nixpkgs.nixlore.dev>
References: <83871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83871#issuecomment-606595176
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder what it'd take to optionally disable generating docs for `configuration.nix`, but leave docs enabled for the CLI tooling. Then the configuration.nix could have a stub man page saying "Not generated because it is slow, see <url> <url> <url>"
