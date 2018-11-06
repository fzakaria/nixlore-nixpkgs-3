From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.ssreflect: refactor choice of source version
Date: Tue, 06 Nov 2018 15:00:45 +0000
Message-ID: <49780.rc231155966@nixpkgs.nixlore.dev>
In-Reply-To: <49780.rc231127326@nixpkgs.nixlore.dev>
References: <49780@nixpkgs.nixlore.dev> <49780.rc231127326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49780#discussion_r231155966
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/ssreflect/default.nix b/pkgs/development/coq-modules/ssreflect/default.nix
> @@ -2,26 +2,20 @@
> [...]
> -    "8.8" = param_1_7;
> -    "8.9" = param_1_7;
> -
> -  };
> -  param = params."${coq.coq-version}";
>  in
>  
>  stdenv.mkDerivation {

Feel free to go ahead and push another commit changing this.
