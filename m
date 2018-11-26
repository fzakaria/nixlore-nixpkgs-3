From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use a NixOS module for generating the gdk-pixbuf loaders cache.
Date: Mon, 26 Nov 2018 21:59:04 +0000
Message-ID: <42562.c441814840@nixpkgs.nixlore.dev>
In-Reply-To: <42562@nixpkgs.nixlore.dev>
References: <42562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42562#issuecomment-441814840
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@s9gf4ult You need to checkout the nixos-18.09 branch from the nixpkgs-channels repository, cherry-pick the patch (which was merged to master already) and then do nixos-rebuild using that nixpkgs repository. Sorry I can't provide specific commands right now, if you ask in the #nixos channel on IRC someone should be able to help you out.
