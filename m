From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynamic-colors: 0.2.2.1 -> 0.2.2.2
Date: Wed, 21 Aug 2019 20:30:33 +0000
Message-ID: <67169.rc316388100@nixpkgs.nixlore.dev>
In-Reply-To: <67169.patch.ed2914515549@nixpkgs.nixlore.dev>
References: <67169@nixpkgs.nixlore.dev> <67169.patch.ed2914515549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67169#discussion_r316388100
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dynamic-colors/default.nix b/pkgs/tools/misc/dynamic-colors/default.nix
> @@ -1,38 +1,26 @@
> [...]
> +    substituteInPlace bin/dynamic-colors \
>        --replace /usr/share/dynamic-colors $out/share/dynamic-colors
>    '';
>  
>    meta = with stdenv.lib; {
>      description = "Change terminal colors on the fly";
> -    homepage    = https://github.com/peterhoeg/dynamic-colors;
> +    homepage    = "https://github.com/peterhoeg/dynamic-colors";

Is there a reason for putting this URL in quotes?
