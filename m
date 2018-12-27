From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qogir-theme: init at 2018-11-12
Date: Thu, 27 Dec 2018 11:41:26 +0000
Message-ID: <52918.rc244137260@nixpkgs.nixlore.dev>
In-Reply-To: <52918.rc244081559@nixpkgs.nixlore.dev>
References: <52918@nixpkgs.nixlore.dev> <52918.rc244081559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52918#discussion_r244137260
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/qogir/default.nix b/pkgs/data/themes/qogir/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "qogir-${version}";
> +  version = "2018-11-12";
> +
> +  src = fetchFromGitHub {
> +    owner = "vinceliuice";
> +    repo = "qogir-theme";

Done.
