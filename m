From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpgframework: init at 5.6.1; commlink6: init at 1.14.0
Date: Fri, 27 Nov 2026 15:03:01 +0000
Message-ID: <589177.rc4720920229@nixpkgs.nixlore.dev>
In-Reply-To: <589177.patch.84da4632f6ff@nixpkgs.nixlore.dev>
References: <589177@nixpkgs.nixlore.dev> <589177.patch.84da4632f6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589177#discussion_r4720920229
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127150301.VzQi0XY0VlEI477Nc5jcCwWlY6r2HT5HG1OUul_Snps@z>

> diff --git a/pkgs/by-name/rp/rpgframework/package.nix b/pkgs/by-name/rp/rpgframework/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Build Framework";
> +    homepage = "https://www.rpgframework.de";
> +    downloadPage = "https://bitbucket.org/rpgframework-cloud/rpgframework/src/master/";
> +    license = lib.licenses.gpl2Only;

Where does this come from? Neither the linked repository nor the home page have an obvious license statement. The closest I could find was at https://bitbucket.org/rpgframework-cloud/rpgframework/src/b49017b96b7cce12d5f350c268eb88b6221ec41f/pom.xml#lines-15, which mentions the LGPL, not the GPL.
