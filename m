From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetLogo: init 6.0.4
Date: Mon, 12 Nov 2018 07:17:02 +0000
Message-ID: <49376.rc232552150@nixpkgs.nixlore.dev>
In-Reply-To: <49376.rc232465764@nixpkgs.nixlore.dev>
References: <49376@nixpkgs.nixlore.dev> <49376.rc232465764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49376#discussion_r232552150
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/netlogo/default.nix b/pkgs/applications/science/misc/netlogo/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "NetLogo-${version}";
> +  version = "6.0.4";
> +
> +
> +  src = fetchurl {
> +    url = "https://ccl.northwestern.edu/netlogo/6.0.4/NetLogo-6.0.4-64.tgz";

Thank you! Will do!
