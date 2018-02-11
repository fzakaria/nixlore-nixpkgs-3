From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: init at unstable-2018-02-02
Date: Sun, 11 Feb 2018 09:46:43 +0000
Message-ID: <34830.rc167428172@nixpkgs.nixlore.dev>
In-Reply-To: <34830.patch.ac5e4d49906b@nixpkgs.nixlore.dev>
References: <34830@nixpkgs.nixlore.dev> <34830.patch.ac5e4d49906b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34830#discussion_r167428172
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lego/default.nix b/pkgs/tools/admin/lego/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit rev;
> +    url = "https://github.com/xenolf/lego";
> +    sha256 = "11a9gcgi3317z4lb1apkf6dnbjhf7xni0670nric3fbf5diqfwh2";
> +  };
> +
> +  goPackagePath = "github.com/xenolf/lego";
> +  goDeps = ./deps.nix;
> +  subPackages = [ "." ];

This is useless I guess
