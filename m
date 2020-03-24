From: "jerengie" <jerengie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.slither-analyzer: fixed dependencies (+1 package)
Date: Tue, 24 Mar 2020 22:23:41 +0000
Message-ID: <82346.rc397498099@nixpkgs.nixlore.dev>
In-Reply-To: <82346.rc397423143@nixpkgs.nixlore.dev>
References: <82346@nixpkgs.nixlore.dev> <82346.rc397423143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82346#discussion_r397498099
X-GitHub-Login: jerengie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Abstraction layer for smart contract build systems";
> +    longDescription = ''
> +      Crytic-compile is a library to help smart contract compilation.
> +      It is used in many Crytic tools, e.g. Slither.
> +    '';
> +    homepage = https://github.com/crytic/crytic-compile;

> @jerengie thanks, this looks good! (modulo the changes outlined by @jonringer)
> Would you consider adding yourself to the maintainers? I'm not using this anymore.

Thank you. Sure, I now added myself to the list of maintainers for `slither-analyzer`.
