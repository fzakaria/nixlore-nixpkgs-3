From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sat, 23 Sep 2017 05:13:39 +0000
Message-ID: <29290.c331611434@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-331611434
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use version control on my configuration.nix that often, but looking at my commits now it appears I _did_ switch to gdm right around the time this all broke. Now that I'm starting to realize commenting things out and then rebuilding often doesn't delete everything they've installed I wonder if that could be it.
