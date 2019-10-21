From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pifs: add
Date: Mon, 21 Oct 2019 06:55:54 +0000
Message-ID: <71504.rc336860071@nixpkgs.nixlore.dev>
In-Reply-To: <71504.patch.2c2a165b0eb8@nixpkgs.nixlore.dev>
References: <71504@nixpkgs.nixlore.dev> <71504.patch.2c2a165b0eb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71504#discussion_r336860071
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/pifs/default.nix b/pkgs/tools/filesystems/pifs/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +in stdenv.mkDerivation {
> +  pname = "pifs";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "philipl";
> +    repo = "pifs";
> +    rev = "3d9cc9db6a01234833c3d77c0846e20485763639";

So it's not version `1.0`
