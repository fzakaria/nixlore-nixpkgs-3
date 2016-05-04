From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium somehow tries to read `~/.nixpkgs/config.nix` during `nixos-rebuild build`
Date: Wed, 04 May 2016 20:06:33 +0000
Message-ID: <15225.c216985709@nixpkgs.nixlore.dev>
In-Reply-To: <15225@nixpkgs.nixlore.dev>
References: <15225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15225#issuecomment-216985709
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz: The referenced commit won't fix other things, like for example if something like `crossSystem` is used.
