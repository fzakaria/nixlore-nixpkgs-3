From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No documentation in manuals on using overlays for nixos
Date: Fri, 15 Sep 2017 21:21:18 +0000
Message-ID: <28558.c329907138@nixpkgs.nixlore.dev>
In-Reply-To: <28558@nixpkgs.nixlore.dev>
References: <28558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28558#issuecomment-329907138
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to mention that the initial intent of not adding overlay documentation in the Nixpkgs documentation was deliberate, because the Nixpkgs documentation deals with Nixpkgs and not NixOS.

If we want to add NixOS specific documentation for overlays, we should probably do it as part of the documentation for `nixos/modules/misc/nixpkgs.nix` module.
