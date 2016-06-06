From: "akavel" <akavel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Mon, 06 Jun 2016 21:33:36 +0000
Message-ID: <9250.c224095407@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-224095407
X-GitHub-Login: akavel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@therealpxc Does Nix support union filesystems? And aren't Nix store paths mounted readonly?

By the way, note that https://github.com/capr/multigit could possibly also be used as a workaround for managing dotfiles, although I can't see how to best match it with Nix yet.
