From: "ryanorendorff" <ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda cubical
Date: Tue, 19 May 2020 08:07:59 +0000
Message-ID: <76994.rc427108885@nixpkgs.nixlore.dev>
In-Reply-To: <76994.rc427104726@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev> <76994.rc427104726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994#discussion_r427108885
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  sourceDirectories = [ "." ];
> +
> +  meta = with stdenv.lib; {
> +    description =
> +      "A cubical type theory library for use with the Agda compiler";
> +    license = stdenv.lib.licenses.mit;
> +    platforms = stdenv.lib.platforms.unix;
> +    maintainers = with maintainers; [ ryanorendorff ];

Sure!
