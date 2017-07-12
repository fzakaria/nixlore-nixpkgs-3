From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] houdini: init at 16.0.633
Date: Wed, 12 Jul 2017 12:37:02 +0000
Message-ID: <27326.rc126941405@nixpkgs.nixlore.dev>
In-Reply-To: <27326.patch.41802312fb90@nixpkgs.nixlore.dev>
References: <27326@nixpkgs.nixlore.dev> <27326.patch.41802312fb90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27326#discussion_r126941405
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/runtime.nix b/pkgs/applications/misc/houdini/runtime.nix
> @@ -0,0 +1,75 @@
> [...]
> +  version = "16.0.633";
> +  name = "houdini-runtime-${version}";
> +  src = requireFile rec {
> +    name = "houdini-16.0.633-linux_x86_64_gcc4.8.tar.gz";
> +    sha256 = "1laxncwgsr4hj53bn4pn9ibv3pkrpliwxlx0558wgnhq42js3wvl";
> +    message = ''
> +      This nix expression requires that ${name} is already part of the store.
> +      Download it from SideFX's website and add it to the nix store with:

Is there any url you can point the user to?
