From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] way-cooler: Remove
Date: Tue, 14 Jan 2020 19:14:54 +0000
Message-ID: <77690.rc366523132@nixpkgs.nixlore.dev>
In-Reply-To: <77690.patch.29bb16a9cd00@nixpkgs.nixlore.dev>
References: <77690@nixpkgs.nixlore.dev> <77690.patch.29bb16a9cd00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77690#discussion_r366523132
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -158,7 +158,6 @@
>    ./programs/venus.nix
>    ./programs/vim.nix
>    ./programs/wavemon.nix
> -  ./programs/way-cooler.nix

And also a `mkRemovedOptionModule` in `rename.nix` for the module removal
