From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell doesn't build because of gjs-internals dependency
Date: Tue, 29 Aug 2017 11:39:53 +0000
Message-ID: <28658.c325637621@nixpkgs.nixlore.dev>
In-Reply-To: <28658@nixpkgs.nixlore.dev>
References: <28658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28658#issuecomment-325637621
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it seems I have run afoul of something called `History Simplification` in git. `git log --full-history -- pkgs/desktops/gnome-3/3.22/core/gjs/default.nix`. Shows the correct history. Sorry.
