From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.50 -> 0.54.0
Date: Sun, 17 Feb 2019 20:27:46 +0000
Message-ID: <55915.rc257521614@nixpkgs.nixlore.dev>
In-Reply-To: <55915.patch.e097461880f6@nixpkgs.nixlore.dev>
References: <55915@nixpkgs.nixlore.dev> <55915.patch.e097461880f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55915#discussion_r257521614
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hugo/deps.nix b/pkgs/applications/misc/hugo/deps.nix
> @@ -1,5 +1,23 @@
> +# file generated from go.mod using vgo2nix (https://github.com/adisbladis/vgo2nix)
>  [
> -
> +  {
> +    goPackagePath = "github.com/gobuffalo/envy";
> +    fetch = {
> +      type = "git";
> +      url = "https://github.com/gobuffalo/envy";

I have not found any references to this in the go code itself.
Do you know where this is used?
