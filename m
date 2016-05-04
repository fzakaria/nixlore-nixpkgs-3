From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium somehow tries to read `~/.nixpkgs/config.nix` during `nixos-rebuild build`
Date: Wed, 04 May 2016 20:11:36 +0000
Message-ID: <15225.c216986971@nixpkgs.nixlore.dev>
In-Reply-To: <15225@nixpkgs.nixlore.dev>
References: <15225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15225#issuecomment-216986971
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, thanks @aszlig. Won't PR the temp fix it then.

I opened #15230 to discuss ways of automatically catching these dependencies.
