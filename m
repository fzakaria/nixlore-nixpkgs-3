From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: init at 1.1.2
Date: Thu, 09 Jan 2020 04:25:57 +0000
Message-ID: <74893.rc364554612@nixpkgs.nixlore.dev>
In-Reply-To: <74893.rc359697862@nixpkgs.nixlore.dev>
References: <74893@nixpkgs.nixlore.dev> <74893.rc359697862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74893#discussion_r364554612
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    autoPatchelf tests examples
> +  '';
> +
> +  meta = with lib; {
> +    description = "Deep Neural Network Library (DNNL)";
> +    homepage = "https://intel.github.io/mkl-dnn/dev_guide_transition_to_dnnl.html";
> +    license = licenses.asl20;
> +    platforms = platforms.all;

Updated accordingly
