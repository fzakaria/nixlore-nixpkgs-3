From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cd-hit: init at 4.8.1
Date: Sun, 14 Apr 2019 01:55:27 +0000
Message-ID: <58362.rc275137905@nixpkgs.nixlore.dev>
In-Reply-To: <58362.patch.9fbf8625f190@nixpkgs.nixlore.dev>
References: <58362@nixpkgs.nixlore.dev> <58362.patch.9fbf8625f190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58362#discussion_r275137905
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/cd-hit/default.nix b/pkgs/applications/science/biology/cd-hit/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  version = "4.8.1";
> +  pname = "cd-hit";
> +
> +  src = fetchFromGitHub {
> +    owner = "weizhongli";
> +    repo = pname;

The repo name is "cdhit" not "cd-hit".
