From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xflux-gui: init at 1.1.1
Date: Mon, 23 May 2016 00:20:16 +0000
Message-ID: <15610.c220865617@nixpkgs.nixlore.dev>
In-Reply-To: <15610@nixpkgs.nixlore.dev>
References: <15610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15610#issuecomment-220865617
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Good point, thanks.

The github repo for xflux-gui contains a copy of the xflux binary (itself non-free) and while I'm not using it, does that mean the entire github repo is non-free and shouldn't be cached by the nixos cache? I think I might have to mark the whole thing as ~~'nonfree'~~ unfree. Thoughts?
