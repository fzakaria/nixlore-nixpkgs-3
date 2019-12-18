From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Wed, 18 Dec 2019 13:41:25 +0000
Message-ID: <75866.rc359347886@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.4f19003feccd@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.4f19003feccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r359347886
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/spacenavd/default.nix b/pkgs/misc/drivers/spacenavd/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "1kmg5wa7xp6y8mkzi2hccz1fpcbwzg0wna5wp7kibrn04j0kqjfj";
> +  };
> +
> +  buildInputs = [ libX11 ];
> +
> +  configureFlags = [ "--disable-debug"];
> +
> +  meta = {

same here
