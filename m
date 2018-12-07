From: "nlvw" <nlvw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: init at 1.6.0
Date: Fri, 07 Dec 2018 17:10:41 +0000
Message-ID: <51637.rc239880799@nixpkgs.nixlore.dev>
In-Reply-To: <51637.rc239760985@nixpkgs.nixlore.dev>
References: <51637@nixpkgs.nixlore.dev> <51637.rc239760985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51637#discussion_r239880799
X-GitHub-Login: nlvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden-cli/default.nix b/pkgs/tools/security/bitwarden-cli/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub, nodejs }:
> +
> +stdenv.mkDerivation rec {
> +  name = "bitwarden-cli-${version}";
> +  version = "v1.6.0";

I've pushed a commit to fix the version string.  I only found one instance of trailing white space and I went ahead and cleaned that up as well.
