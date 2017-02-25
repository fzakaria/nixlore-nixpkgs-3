From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] VIM: module
Date: Sat, 25 Feb 2017 07:14:58 +0000
Message-ID: <23089.rc103073426@nixpkgs.nixlore.dev>
In-Reply-To: <23089@nixpkgs.nixlore.dev>
References: <23089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23089#discussion_r103073426
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -191,6 +191,7 @@
>    ./services/development/hoogle.nix
>    ./services/editors/emacs.nix
>    ./services/editors/infinoted.nix
> +  ./services/editors/vim.nix

Remove this line as there is no vim service.
