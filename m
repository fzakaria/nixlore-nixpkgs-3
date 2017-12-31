From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beegfs: init at 6.17
Date: Sun, 31 Dec 2017 05:10:32 +0000
Message-ID: <33157.rc159133881@nixpkgs.nixlore.dev>
In-Reply-To: <33157.patch.b7fdefc8a418@nixpkgs.nixlore.dev>
References: <33157@nixpkgs.nixlore.dev> <33157.patch.b7fdefc8a418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33157#discussion_r159133881
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/beegfs.nix b/nixos/tests/beegfs.nix
> @@ -0,0 +1,117 @@
> [...]
> +  };
> +   
> +in
> +{
> +  name = "beegfs";
> +  
> +  nodes = {
> +#admon = admon;

Why is `admon` commented out?
