From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brial: init at 1.2.3
Date: Sat, 14 Apr 2018 08:31:56 +0000
Message-ID: <38794.rc181545970@nixpkgs.nixlore.dev>
In-Reply-To: <38794.rc181545708@nixpkgs.nixlore.dev>
References: <38794@nixpkgs.nixlore.dev> <38794.rc181545708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38794#discussion_r181545970
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/brial/default.nix b/pkgs/development/libraries/science/math/brial/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkgconfig
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/BRiAl/BRiAl;

I think that is less clear than explicitly stating it. Its just more or less a coincidence that those two are the same.
