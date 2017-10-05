From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep: init at 0.3.1
Date: Thu, 05 Oct 2017 06:49:53 +0000
Message-ID: <30108.rc142858507@nixpkgs.nixlore.dev>
In-Reply-To: <30108.patch.4a3ed5d531fb@nixpkgs.nixlore.dev>
References: <30108@nixpkgs.nixlore.dev> <30108.patch.4a3ed5d531fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30108#discussion_r142858507
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dep/default.nix b/pkgs/development/tools/dep/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Go dependency management tool";
> +    homepage = https://github.com/golang/dep;
> +    maintainers = [ maintainers.carlsverre ];
> +    platforms = platforms.linux;
> +  };

Add the license: `license = licenses.bsd3;`
