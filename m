From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Sat, 01 Jun 2019 00:34:49 +0000
Message-ID: <29661.c497897227@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-497897227
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, just noticed this discussion -- since I posted the original version I had issues with include files also and made some changes. If you look at the latest version on my fork I added an `-isystem` flag, see here: https://github.com/codedownio/nixpkgs/blob/codedown-19.06/pkgs/applications/science/misc/root/cling.nix . Hopefully that helps.
