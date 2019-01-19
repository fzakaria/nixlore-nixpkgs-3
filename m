From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak does not work: The name org.freedesktop.Flatpak.SystemHelper was not provided by any .service files
Date: Sat, 19 Jan 2019 12:16:13 +0000
Message-ID: <54312.c455775414@nixpkgs.nixlore.dev>
In-Reply-To: <54312@nixpkgs.nixlore.dev>
References: <54312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54312#issuecomment-455775414
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you enable it with [`services.flatpak.enable = true;`](https://nixos.org/nixos/options.html#flatpak) in `configuration.nix`? It won't really work without the module.
