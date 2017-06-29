From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buku: Enabled tests and added shell completion
Date: Thu, 29 Jun 2017 18:38:43 +0000
Message-ID: <26968.rc124880838@nixpkgs.nixlore.dev>
In-Reply-To: <26968.rc124870564@nixpkgs.nixlore.dev>
References: <26968@nixpkgs.nixlore.dev> <26968.rc124870564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26968#discussion_r124880838
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/buku/default.nix b/pkgs/applications/misc/buku/default.nix
> @@ -12,20 +11,41 @@ with pythonPackages; buildPythonApplication rec {
>      sha256 = "1a33x3197vi5s8rq5fvhy021jdlsc8ww8zc4kysss6r9mvdlk7ax";
>    };
>  
> +  buildInputs = [

Fixed
