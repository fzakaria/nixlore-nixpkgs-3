From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verifpal: init at 0.2
Date: Wed, 28 Aug 2019 08:37:09 +0000
Message-ID: <67607.rc318458171@nixpkgs.nixlore.dev>
In-Reply-To: <67607.patch.792bb4f7f695@nixpkgs.nixlore.dev>
References: <67607@nixpkgs.nixlore.dev> <67607.patch.792bb4f7f695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67607#discussion_r318458171
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/verifpal/default.nix b/pkgs/tools/security/verifpal/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cp go/src/$goPackagePath/build/bin/linux/verifpal $bin/bin/
> +  '';
> +
> +  meta = {
> +    homepage = "https://verifpal.com/";
> +    description = "Cryptographic protocol analysis for students and engineers";
> +    maintainers = with lib.maintainers; [ zimbatm ];
> +    licenses = with lib.licenses; [ gpl3 ];

`license = ...`
