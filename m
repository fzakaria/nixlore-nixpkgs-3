From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux (and possibly others): missing man-pages when installed via nix-shell
Date: Thu, 04 May 2017 16:42:33 +0000
Message-ID: <25483.c299241867@nixpkgs.nixlore.dev>
In-Reply-To: <25483@nixpkgs.nixlore.dev>
References: <25483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25483#issuecomment-299241867
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a case for multiple output packages. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/tmux/default.nix#L18
The man page resides in `pkgs.tmux.man` subattribute
