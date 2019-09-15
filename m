From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kdeconnect: Added programs.kdeconnect option
Date: Sun, 15 Sep 2019 14:59:42 +0000
Message-ID: <63899.rc324467220@nixpkgs.nixlore.dev>
In-Reply-To: <63899.patch.42af3b3ab733@nixpkgs.nixlore.dev>
References: <63899@nixpkgs.nixlore.dev> <63899.patch.42af3b3ab733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63899#discussion_r324467220
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
> @@ -0,0 +1,24 @@
> [...]
> +{
> +  options.programs.kdeconnect = {
> +    enable = mkEnableOption "kdeconnect";
> +    package = mkOption {
> +      default = pkgs.kdeconnect;
> +      type = types.package;
> +      description=''
> +        The package providing the implementation for kdeconnect

Missing period at end of sentence.
