From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mask-rcnn: init at 2.1
Date: Thu, 20 Feb 2020 05:42:22 +0000
Message-ID: <80520.rc381775956@nixpkgs.nixlore.dev>
In-Reply-To: <80520.rc381656887@nixpkgs.nixlore.dev>
References: <80520@nixpkgs.nixlore.dev> <80520.rc381656887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80520#discussion_r381775956
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mask-rcnn/default.nix b/pkgs/development/python-modules/mask-rcnn/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +      
> +  propagatedBuildInputs = [
> +    imgaug
> +    numpy
> +    scipy
> +    pillow
> +    cython

done.
