From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopro: init at 1.0
Date: Tue, 30 Jul 2019 23:39:55 +0000
Message-ID: <65607.rc308987475@nixpkgs.nixlore.dev>
In-Reply-To: <65607.rc308982203@nixpkgs.nixlore.dev>
References: <65607@nixpkgs.nixlore.dev> <65607.rc308982203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65607#discussion_r308987475
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/gopro/default.nix b/pkgs/tools/video/gopro/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "gopro-linux";
> +    rev = version;
> +    sha256 = "0sb9vpiadrq8g4ag828h8mvq01fg0306j0wjwkxdmwfqync1128l";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''

sounds good.
