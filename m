From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Thu, 29 Aug 2019 16:40:51 +0000
Message-ID: <66600.rc319167383@nixpkgs.nixlore.dev>
In-Reply-To: <66600.rc317423361@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev> <66600.rc317423361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#discussion_r319167383
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sasquatch/default.nix b/pkgs/tools/filesystems/sasquatch/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "devttys0";
> +    repo = "sasquatch";
> +    rev = "3e0cc40fc6dbe32bd3a5e6c553b3320d5d91ceed";
> +    sha256 = "19lhndjv7v9w6nmszry63zh5rqii9v7wvsbpc2n6q606hyz955g2";
> +  } + "/patches/patch0.txt";
> +in
> +stdenv.mkDerivation rec {
> +  name = "sasquatch";

I agree that `4.3` would be the appropriate value here.
