From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Emacs packages update: 2019-04-08
Date: Mon, 08 Apr 2019 09:32:13 +0000
Message-ID: <59153.rc272958680@nixpkgs.nixlore.dev>
In-Reply-To: <59153.patch.5c8d0fe4b55c@nixpkgs.nixlore.dev>
References: <59153@nixpkgs.nixlore.dev> <59153.patch.5c8d0fe4b55c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59153#discussion_r272958680
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/elpa-packages.nix b/pkgs/applications/editors/emacs-modes/elpa-packages.nix
> @@ -45,6 +45,7 @@ self:
>        stream = markBroken super.stream; # requires emacs-25
>        cl-lib = null; # builtin
>        tle = null; # builtin
> +      advice = null; # builtin

Required by `guess-language`: http://git.savannah.gnu.org/cgit/emacs/elpa.git/commit/?h=externals/guess-language&id=32b3824d2c12ae6b3001c15018c67209c53f0fa7
