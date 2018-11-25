From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcenter: init at 0.5.0
Date: Sun, 25 Nov 2018 23:27:05 +0000
Message-ID: <49267.rc236096014@nixpkgs.nixlore.dev>
In-Reply-To: <49267.rc236095593@nixpkgs.nixlore.dev>
References: <49267@nixpkgs.nixlore.dev> <49267.rc236095593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49267#discussion_r236096014
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pgcenter/deps.nix b/pkgs/tools/misc/pgcenter/deps.nix
> @@ -0,0 +1,111 @@
> +# file generated from Gopkg.lock using dep2nix (https://github.com/nixcloud/dep2nix)

You can use https://github.com/adisbladis/vgo2nix to generate a deps.nix, because they're using go.mod
