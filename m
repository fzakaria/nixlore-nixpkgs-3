From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Introduce environment.profileRelativeSessionVariables
Date: Tue, 17 Sep 2019 12:13:23 +0000
Message-ID: <68492.rc325131466@nixpkgs.nixlore.dev>
In-Reply-To: <68492.patch.6663a795a3da@nixpkgs.nixlore.dev>
References: <68492@nixpkgs.nixlore.dev> <68492.patch.6663a795a3da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68492#discussion_r325131466
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
> @@ -30,7 +32,7 @@ in
>        ];
>  
>      # TODO: move most of these elsewhere
> -    environment.profileRelativeEnvVars =
> +    environment.profileRelativeSessionVariables =

Should we be using `environment.sessionVariables` for the assignments to `environment.variables` above as well?
