From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gams: init at 25.02
Date: Tue, 01 May 2018 08:54:54 +0000
Message-ID: <39603.rc185188110@nixpkgs.nixlore.dev>
In-Reply-To: <39603.patch.9668a66948cf@nixpkgs.nixlore.dev>
References: <39603@nixpkgs.nixlore.dev> <39603.patch.9668a66948cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39603#discussion_r185188110
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gams/default.nix b/pkgs/tools/misc/gams/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    description = "General Algebraic Modeling System";
> +    longDescription = ''
> +      The General Algebraic Modeling System is a high-level modeling system for mathematical optimization.
> +      GAMS is designed for modeling and solving linear, nonlinear, and mixed-integer optimization problems.
> +    '';
> +    homepage = https://www.gams.com/;
> +    license = licenses.unfree;
> +    maintainers = [ maintainers.scriptkiddi ];

In the file above, you have a capitalized `S`.
