From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson support for clang broken
Date: Thu, 31 May 2018 21:14:07 +0000
Message-ID: <39936.c393682665@nixpkgs.nixlore.dev>
In-Reply-To: <39936@nixpkgs.nixlore.dev>
References: <39936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39936#issuecomment-393682665
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume `cc` is being set at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/meson/default.nix#L73 and substituted in by default somewhere.
