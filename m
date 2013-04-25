From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merging x-updates
Date: Thu, 25 Apr 2013 08:58:49 +0000
Message-ID: <490.c16995625@nixpkgs.nixlore.dev>
In-Reply-To: <490@nixpkgs.nixlore.dev>
References: <490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490#issuecomment-16995625
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Ah, yes, I should mention that to if you want to **get substitutes** from Hydra, you probably have to run `sudo nix-pull http://hydra.nixos.org/jobset/nixpkgs/xorg-test/channel/latest/MANIFEST`
- LibreOffice: it would be nice if someone updated it, but probably **nothing depends on it**, so it can be done anytime in master.
- **Fonts**: well, yes, IMO one of the main things to think about is what default font settings we want. Configurability should work through at least env-vars and /etc/*. I think the options can be found from the homepage http://www.infinality.net/blog/infinality-freetype-patches/ .

@viric: I edited your comments, github doesn't seem to handle citations from e-mails well, it wasn't easy to distinguish who wrote what.
