From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wang-fonts: init at 1.3.0
Date: Fri, 11 Dec 2026 21:20:21 +0000
Message-ID: <600243.rc4894068875@nixpkgs.nixlore.dev>
In-Reply-To: <600243.patch.eeec4cba08be@nixpkgs.nixlore.dev>
References: <600243@nixpkgs.nixlore.dev> <600243.patch.eeec4cba08be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600243#discussion_r4894068875
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211212021.oVqnlHzKBSjAZRIrvCXR6EnLiVbqAnBqLhFt_yU7onM@z>

> diff --git a/pkgs/by-name/wa/wang-fonts/package.nix b/pkgs/by-name/wa/wang-fonts/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = {
> +    description = "Chinese TrueType fonts by Dr. Hann-Tzong Wang";
> +    homepage = "https://code.google.com/archive/p/wangfonts/";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ sheep ];
> +    platforms = lib.platforms.all;
> +  };
> +}

following
```suggestion
})
```
