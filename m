From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gerbil
Date: Tue, 05 Dec 2017 17:55:54 +0000
Message-ID: <32329.c349386552@nixpkgs.nixlore.dev>
In-Reply-To: <32329@nixpkgs.nixlore.dev>
References: <32329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32329#issuecomment-349386552
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed the 415 and 836 are the number of commits and make it easy to order the version numbers. These versions are taken from git describe --tags (stripping the leading v from the tag, so nix recognizes it's version numbers indeed).

I can switch to date if you prefer, but the above is what Gerbil natively uses, and that Gambit may use in the future.
