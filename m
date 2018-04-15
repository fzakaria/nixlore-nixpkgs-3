From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcalc: init at 1.2
Date: Sun, 15 Apr 2018 10:42:01 +0000
Message-ID: <38755.rc181578022@nixpkgs.nixlore.dev>
In-Reply-To: <38755.rc181556092@nixpkgs.nixlore.dev>
References: <38755@nixpkgs.nixlore.dev> <38755.rc181556092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38755#discussion_r181578022
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/lrcalc/default.nix b/pkgs/applications/science/math/lrcalc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.2";
> +  pname = "lrcalc";
> +  name = "${pname}-${version}";
> +
> +  src = fetchFromBitbucket {

I personally prefer it this way (`fetchFromVCS`).
