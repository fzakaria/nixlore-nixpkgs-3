From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verifpal: init at 0.2
Date: Wed, 28 Aug 2019 08:36:56 +0000
Message-ID: <67607.rc318458075@nixpkgs.nixlore.dev>
In-Reply-To: <67607.patch.027b117feee1@nixpkgs.nixlore.dev>
References: <67607@nixpkgs.nixlore.dev> <67607.patch.027b117feee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67607#discussion_r318458075
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pigeon/default.nix b/pkgs/development/tools/pigeon/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "1n0zqidwbqqfslrirpbqw14ylgiry6ggcp9ll4h8rf1chqwk6dhv";
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/mna/pigeon";
> +    description = "a PEG parser generator for Go";
> +    maintainers = with lib.maintainers; [ zimbatm ];
> +    licenses = with lib.licenses; [ bsd3 ];

`license = ...`
