From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gts: propagate glib
Date: Sat, 28 Sep 2019 02:15:24 +0000
Message-ID: <68084.c536144004@nixpkgs.nixlore.dev>
In-Reply-To: <68084@nixpkgs.nixlore.dev>
References: <68084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68084#issuecomment-536144004
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that some packages (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/openjdk/8.nix#L225) manually add a propagated build input to a non-default output. I wonder if we should try to add a `dev` output to gts that propagates `glib`.
