From: "cryptix" <cryptix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libnabo and libpointmatcher
Date: Tue, 27 Sep 2016 13:58:29 +0000
Message-ID: <18837.rc80698281@nixpkgs.nixlore.dev>
In-Reply-To: <18837.rc80360373@nixpkgs.nixlore.dev>
References: <18837@nixpkgs.nixlore.dev> <18837.rc80360373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18837#discussion_r80698281
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnabo/default.nix b/pkgs/development/libraries/libnabo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "1.0.6";
> +  name = "libnabo-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "ethz-asl";
> +    repo = "libnabo";
> +    rev = "2df86e0ecdd712e9d0fdd9f268610156263a88f1";

Cool, done.
