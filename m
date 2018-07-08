From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.72.1 -> 0.73.0
Date: Sun, 08 Jul 2018 08:16:24 +0000
Message-ID: <43153.rc200832936@nixpkgs.nixlore.dev>
In-Reply-To: <43153.rc200827772@nixpkgs.nixlore.dev>
References: <43153@nixpkgs.nixlore.dev> <43153.rc200827772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43153#discussion_r200832936
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "home-assistant-frontend";
> -  version = "20180622.1";
> +  version = "20180704.0";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1kzz1cmnpmsnrbc9amjcg8rb4a544xx2mpq4g23si6rk46b7n0x7";
> +    sha256 = "eb6c0f330e4320092de708750675e3e973038a8b05928734b71a38d5a3ee66cf";

I prefer using the base16 hash from PyPI because it can easily be checked for correctness.
