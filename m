From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Wed, 26 Mar 2014 17:20:42 +0000
Message-ID: <2020.c38712620@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38712620
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unimportant note: the nix expression for Freetype seems to be confusing between licences and patents: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/freetype/default.nix#L68

Enabling patent encumbered code doesn't change the licence of Freetype. It's still GPL/FTL. Maybe we need a way to track patented code in the metadata as a separate field? Such a feature could then be used to prevent distribution by Hydra.
