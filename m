From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fparser: init at 4.5.1
Date: Tue, 07 Apr 2020 19:22:45 +0000
Message-ID: <84654.rc405055449@nixpkgs.nixlore.dev>
In-Reply-To: <84654.rc405054206@nixpkgs.nixlore.dev>
References: <84654@nixpkgs.nixlore.dev> <84654.rc405054206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84654#discussion_r405055449
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fparser/default.nix b/pkgs/applications/science/electronics/fparser/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv
> +, fetchFromGitHub
> +, cmake
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fparser";
> +  version = "4.5.1";

It's buried a bit. See [here](https://github.com/thliebig/fparser/blob/a59e1f51e32096bfe2a0a2640d5dffc7ae6ba37b/docs/fparser.html#L10).
