From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beegfs: init at 6.17
Date: Sun, 31 Dec 2017 06:17:18 +0000
Message-ID: <33157.rc159134258@nixpkgs.nixlore.dev>
In-Reply-To: <33157.rc159133881@nixpkgs.nixlore.dev>
References: <33157@nixpkgs.nixlore.dev> <33157.rc159133881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33157#discussion_r159134258
X-GitHub-Login: markuskowa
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

I removed it for now. admon is not essential but only for monitoring purposes. At the moment I could only test if the service starts successfully.
