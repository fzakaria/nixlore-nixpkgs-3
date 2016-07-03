From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically link OS X applications to ~/Applications
Date: Sun, 03 Jul 2016 14:18:21 +0000
Message-ID: <16455.c230155641@nixpkgs.nixlore.dev>
In-Reply-To: <16455@nixpkgs.nixlore.dev>
References: <16455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16455#issuecomment-230155641
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do think there's room for full .app artifacts to be built in nixpkgs, but by the design of Nix, I'd consider this issue to belong under the Nix issue tracker as an enhancement for nix-env or whatever will follow it. 

Good suggestion :) I'll close this issue here and [reopen it on the nix repo](https://github.com/NixOS/nix/issues/956).

> Eventually, I think we'll want to have some sort of "macOS app wrapper" functionality. This would create a fake .app file, requiring an exe path, some resources, and some .plist metadata. That's all ".app" bundles are really and I don't think they care if it's actually a symlink skeleton and not the real files. This would be especially useful for apps that need to access special Mac APIs that aren't provided to non-apps.

Like that idea 👍
