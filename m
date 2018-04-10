From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add TLAPS and TLA+ Toolbox
Date: Tue, 10 Apr 2018 08:22:48 +0000
Message-ID: <38589.rc180333109@nixpkgs.nixlore.dev>
In-Reply-To: <38589.patch.c4ef846c924c@nixpkgs.nixlore.dev>
References: <38589@nixpkgs.nixlore.dev> <38589.patch.c4ef846c924c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38589#discussion_r180333109
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/tlaplus/toolbox.nix b/pkgs/applications/science/logic/tlaplus/toolbox.nix
> @@ -0,0 +1,80 @@
> [...]
> +    longDescription = ''
> +      Integrated development environment for the TLA+ tools, based on Eclipse. You can use it
> +      to create and edit your specs, run the PlusCal translator, view the pretty-printed
> +      versions of your modules, run the TLC model checker, and run TLAPS, the TLA+ proof system.
> +    '';
> +    # http://lamport.azurewebsites.net/tla/license.html
> +    license = with lib.licenses; [ mit ];
> +    platforms = stdenv.lib.platforms.linux;

And this.
