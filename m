From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide our manuals (nix, nixOS, nixOps) as pdf
Date: Sun, 25 Dec 2016 10:53:42 +0000
Message-ID: <21391.c269117827@nixpkgs.nixlore.dev>
In-Reply-To: <21391@nixpkgs.nixlore.dev>
References: <21391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21391#issuecomment-269117827
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toogley you can `nix-build` the html docs yourself. That way you have them offline, and the latest version.  You could even add them to your `environment.systemPackages` or `system.extraDependencies` to make sure you have them always on your system.
