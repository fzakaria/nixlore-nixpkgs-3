From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NEW Athame-zsh
Date: Mon, 02 Dec 2019 04:54:34 +0000
Message-ID: <74804.rc352419939@nixpkgs.nixlore.dev>
In-Reply-To: <74804.patch.bea366d88f6b@nixpkgs.nixlore.dev>
References: <74804@nixpkgs.nixlore.dev> <74804.patch.bea366d88f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74804#discussion_r352419939
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/athame-zsh.nix b/pkgs/shells/zsh/athame-zsh.nix
> @@ -0,0 +1,39 @@
> +{stdenv, vim, zsh, ncurses, isNeovim ? false}:
> +let athame = fetchGit {

use `fetchFromGitHub`
