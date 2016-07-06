From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uzbl: Fix wrong python site-package path
Date: Wed, 06 Jul 2016 08:01:39 +0000
Message-ID: <16740.c230704539@nixpkgs.nixlore.dev>
In-Reply-To: <16740@nixpkgs.nixlore.dev>
References: <16740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16740#issuecomment-230704539
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please use `$out/python.sitePackages` instead.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/3.5/default.nix#L112
