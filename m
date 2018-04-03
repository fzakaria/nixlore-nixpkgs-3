From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hangups: 0.4.4
Date: Tue, 03 Apr 2018 10:02:19 +0000
Message-ID: <38255.rc178772386@nixpkgs.nixlore.dev>
In-Reply-To: <38255.patch.53811622a7a5@nixpkgs.nixlore.dev>
References: <38255@nixpkgs.nixlore.dev> <38255.patch.53811622a7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38255#discussion_r178772386
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/hangups/default.nix b/pkgs/applications/networking/instant-messengers/hangups/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +      src = oldAttrs.src.override {
> +        inherit version;
> +        extension = "zip";
> +        sha256 = "0ka3nximli7wcpy381grn6d75fnpf91050iwdcj4shf53z0m1fg2";
> +      };
> +    }); 
> +  };
> +  pythonPackages = (python3.override { inherit packageOverrides;}).pkgs;

Please add a space after `;`
