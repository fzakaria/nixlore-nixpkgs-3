From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.nautilus: apply interactive_search.patch (by Daniel Wyatt)
Date: Wed, 08 Jul 2015 13:47:46 +0000
Message-ID: <8704.c119584299@nixpkgs.nixlore.dev>
In-Reply-To: <8704@nixpkgs.nixlore.dev>
References: <8704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8704#issuecomment-119584299
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better, I think that the user should put this patch somewhere in the filesystem, and simply override nautilus with `.overrideDerivation (attrs: { patches = attrs.patches + ./my.patch; })`. Closing, I'm not going to add this to nixpkgs sorry.
