From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnote: init at 2.5
Date: Tue, 28 May 2019 17:31:23 +0000
Message-ID: <61979.rc288219173@nixpkgs.nixlore.dev>
In-Reply-To: <61979.rc287580076@nixpkgs.nixlore.dev>
References: <61979@nixpkgs.nixlore.dev> <61979.rc287580076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61979#discussion_r288219173
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/vnote/default.nix b/pkgs/applications/office/vnote/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    icon = "vnote";
> +    comment = description;
> +    desktopName = "VNote";
> +    categories = "Office";
> +  };
> +in stdenv.mkDerivation rec {
> +  version = "2.5";
> +  name = "vnote-v${version}";

fixed, will push shortly
