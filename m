From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-HTTP: add version 4000.2.13
Date: Fri, 02 May 2014 10:24:35 +0000
Message-ID: <2469.c42014245@nixpkgs.nixlore.dev>
In-Reply-To: <2469@nixpkgs.nixlore.dev>
References: <2469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2469#issuecomment-42014245
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about GHC HEAD? 4000.2.13 includes patches which allow it to compile with GHC 7.9. Is wanting to use HEAD in a project that also uses HTTP not a valid use-case?

Where can I overwrite this attribute to force GHC HEAD to use 4000.2.13? Is that the source of [my problems](http://lists.science.uu.nl/pipermail/nix-dev/2014-May/013211.html)?
