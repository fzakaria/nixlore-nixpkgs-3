From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OracleJDK8distro defaults to 141 instead of 144 / Packaging of OracleJDK9distro
Date: Sat, 23 Sep 2017 06:07:42 +0000
Message-ID: <29675.c331613523@nixpkgs.nixlore.dev>
In-Reply-To: <29675@nixpkgs.nixlore.dev>
References: <29675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29675#issuecomment-331613523
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, my question was essentially just whether that was okay. It's worth pointing out that no one ever really learns the Nix language, which most of the time is fine, but every once in a while I get thrown by a line like `super: let self = super.pkgs`. And this especially makes it difficult for me to contribute without handholding after I break tests, for example submitting a PR for OracleJDK9...

Anyway, I regret to say `nixos-rebuild switch` still throws the same error. I've tried both `nix-store` and `nix-prefetch-url` with the manually downloaded 144, but it still wants 141.
