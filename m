From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Floats Library
Date: Mon, 14 Mar 2016 12:44:07 +0000
Message-ID: <13892.c196294651@nixpkgs.nixlore.dev>
In-Reply-To: <13892@nixpkgs.nixlore.dev>
References: <13892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13892#issuecomment-196294651
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: on this. Nix is not a general purpose language, so providing these sorts of library functions may encourage people to start using the language in inappropriate ways (in particular, doing things during NixOS evaluation that are just way too slow).

Note BTW that Nix has floating point numbers since recently (https://github.com/NixOS/nix/pull/762).
