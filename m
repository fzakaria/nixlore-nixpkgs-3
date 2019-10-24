From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Thu, 24 Oct 2019 15:36:31 +0000
Message-ID: <71052.rc338646529@nixpkgs.nixlore.dev>
In-Reply-To: <71052.rc338634975@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev> <71052.rc338634975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#discussion_r338646529
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/imwheel.nix b/nixos/modules/services/x11/imwheel.nix
> @@ -0,0 +1,63 @@
> [...]
> +  {
> +    options = {
> +      services.xserver.imwheel = {
> +        enable = mkEnableOption "IMWheel service";
> +
> +        options = mkOption {
> +          type = types.listOf types.str;
> +          default = ["-d" "-b 45" "--kill"];

good poit, just a negligence on my part. I would use long forms as those are more descriptive, agree?
