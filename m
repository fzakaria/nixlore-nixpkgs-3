From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium somehow tries to read `~/.nixpkgs/config.nix` during `nixos-rebuild build`
Date: Wed, 04 May 2016 19:58:35 +0000
Message-ID: <15225.c216983692@nixpkgs.nixlore.dev>
In-Reply-To: <15225@nixpkgs.nixlore.dev>
References: <15225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15225#issuecomment-216983692
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz: Yeah, that one should really use `pkgs` from `default.nix` instead of that and fall back to the import if auto-called.
