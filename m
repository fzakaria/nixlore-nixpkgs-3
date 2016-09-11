From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithHoogle broken
Date: Sun, 11 Sep 2016 16:46:00 +0000
Message-ID: <17540.c246190106@nixpkgs.nixlore.dev>
In-Reply-To: <17540@nixpkgs.nixlore.dev>
References: <17540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17540#issuecomment-246190106
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti is correct, I collaborated with @ndmitchell on some patches to Hoogle to allow us to get this working again; I have a branch at https://github.com/mdorman/nixpkgs/tree/hoogle-fixup, though it includes some `configuration-common.nix` business to actually patch hoogle; once Neil does a new release, those are no longer necessary and I'd be comfortable merging this.
