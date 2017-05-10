From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux (and possibly others): missing man-pages when installed via nix-shell
Date: Wed, 10 May 2017 01:52:35 +0000
Message-ID: <25483.c300351230@nixpkgs.nixlore.dev>
In-Reply-To: <25483@nixpkgs.nixlore.dev>
References: <25483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25483#issuecomment-300351230
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that using multiple outputs for manpages breaks this man patch for nix-shell: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/man/default.nix#L18-L19 https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/man/share.patch
