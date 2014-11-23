From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add font configuration to configuration.nix
Date: Sun, 23 Nov 2014 18:22:13 +0000
Message-ID: <5094.c64128278@nixpkgs.nixlore.dev>
In-Reply-To: <5094@nixpkgs.nixlore.dev>
References: <5094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5094#issuecomment-64128278
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That kind of configuration must not be done with nixos modules. Create a fonts/conf.d file with the fontconfig xml syntax. Use the environment.etc as you like.
