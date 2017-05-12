From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: trash 0.9.0
Date: Fri, 12 May 2017 14:31:54 +0000
Message-ID: <25713.rc116244757@nixpkgs.nixlore.dev>
In-Reply-To: <25713.patch.232ff39115b9@nixpkgs.nixlore.dev>
References: <25713@nixpkgs.nixlore.dev> <25713.patch.232ff39115b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25713#discussion_r116244757
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/trash/default.nix b/pkgs/os-specific/darwin/trash/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "0.9.0";
> +  name = "trash-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "ali-rantakari";
> +    repo = "trash";
> +    rev = "f68ad25a02e24cc58eb8ef9a493d6dc0122bcd8f";

It would be better to use a release-tag instead of the revision. As there is no release-tag for 0.9.0 could you please ask the Author to create one?
