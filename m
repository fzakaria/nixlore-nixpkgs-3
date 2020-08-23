From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How can I fix a corrupt manifest.nix?
Date: Sun, 23 Aug 2020 12:55:56 +0000
Message-ID: <18279.c678771166@nixpkgs.nixlore.dev>
In-Reply-To: <18279@nixpkgs.nixlore.dev>
References: <18279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18279#issuecomment-678771166
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `sudo rm -r /nix/var/nix/profiles/per-user/user/profile-*-link`

Be careful of doing this if you use home-manager via configuration.nix; it will break your shell, and there is no `home-manager-path/bin/home-manager`.
