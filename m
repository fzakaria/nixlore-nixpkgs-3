From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dapper: init at v0.4.1
Date: Thu, 06 Jun 2019 07:48:34 +0000
Message-ID: <62289.rc291058038@nixpkgs.nixlore.dev>
In-Reply-To: <62289.rc289299191@nixpkgs.nixlore.dev>
References: <62289@nixpkgs.nixlore.dev> <62289.rc289299191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62289#discussion_r291058038
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dapper/default.nix b/pkgs/development/tools/dapper/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Docker Build Wrapper";
> +    homepage = https://github.com/rancher/dapper;
> +    license = licenses.asl20;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ngerstle ];

I have a branch, but didn't create PR yet.
