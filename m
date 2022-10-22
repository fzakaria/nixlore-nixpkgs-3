From: "raindev" <raindev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declare Syncthing GUI password option
Date: Sat, 22 Oct 2022 12:47:00 +0000
Message-ID: <85336.c1287781419@nixpkgs.nixlore.dev>
In-Reply-To: <85336@nixpkgs.nixlore.dev>
References: <85336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85336#issuecomment-1287781419
X-GitHub-Login: raindev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing option `services.syncthing.extraOptions.gui.password` already covers what's being requested in the issue. One of the [secret management schemas](https://nixos.wiki/wiki/Comparison_of_secret_managing_schemes) could be used to deal with the concern of plain text password. There's nothing to do here as far as I can tell.
