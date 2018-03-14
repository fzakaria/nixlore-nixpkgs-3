From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcm: init at 201710
Date: Wed, 14 Mar 2018 17:39:59 +0000
Message-ID: <36928.rc174548580@nixpkgs.nixlore.dev>
In-Reply-To: <36928.rc174386450@nixpkgs.nixlore.dev>
References: <36928@nixpkgs.nixlore.dev> <36928.rc174386450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36928#discussion_r174548580
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pcm/default.nix b/pkgs/os-specific/linux/pcm/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    cp pcm*.x $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Processor counter monitor";
> +    homepage = https://www.intel.com/software/pcm;
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;

Done :)
