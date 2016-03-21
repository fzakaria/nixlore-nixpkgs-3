From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How to use lib.optional keys with configuration.nix
Date: Mon, 21 Mar 2016 09:46:48 +0000
Message-ID: <14097.c199195396@nixpkgs.nixlore.dev>
In-Reply-To: <14097@nixpkgs.nixlore.dev>
References: <14097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14097#issuecomment-199195396
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't have the resources to build all combinations of flags over the whole package set.

Note that this isn't just about Hydra resources but also about increasing the _maintenance_ burden. It's just harder to keep all those versions working.
