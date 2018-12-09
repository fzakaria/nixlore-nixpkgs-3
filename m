From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Metamath: init at 0.167
Date: Sun, 09 Dec 2018 00:01:26 +0000
Message-ID: <51764.rc240020034@nixpkgs.nixlore.dev>
In-Reply-To: <51764.patch.395b69a6a0cb@nixpkgs.nixlore.dev>
References: <51764@nixpkgs.nixlore.dev> <51764.patch.395b69a6a0cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51764#discussion_r240020034
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/metamath/default.nix b/pkgs/development/interpreters/metamath/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "metamath-${version}";
> +  version = "0.167";
> +
> +  buildInputs = [ autoreconfHook ];
> +
> +  src = fetchFromGitHub {

Please copy the comment from GitHub on why we use a mirror.
