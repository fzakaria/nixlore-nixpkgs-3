From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 5.11.3 -> 6.1.2
Date: Mon, 29 Apr 2019 09:37:01 +0000
Message-ID: <58834.rc279294702@nixpkgs.nixlore.dev>
In-Reply-To: <58834.patch.e3690077c515@nixpkgs.nixlore.dev>
References: <58834@nixpkgs.nixlore.dev> <58834.patch.e3690077c515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58834#discussion_r279294702
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -106,5 +106,6 @@ stdenv.mkDerivation rec {
>      license = licenses.bsd3;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ cstrahan ma27 ];
> +    broken = true;

What exactly broke `osquery`'s build here? And have you checked if there are some upstream patches to work around the problem?
