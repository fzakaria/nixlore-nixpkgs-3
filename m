From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] portable generation of configuration files
Date: Fri, 01 Jan 2027 15:28:52 +0000
Message-ID: <577887.rc5117316439@nixpkgs.nixlore.dev>
In-Reply-To: <577887.rc5066120435@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev> <577887.rc5066120435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887#discussion_r5117316439
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/config-files.nix b/pkgs/pkgs-lib/config-files.nix
> @@ -0,0 +1,295 @@
> [...]
> +  configFiles :: {
> +    name :: String,
> +    modules :: [ Module ],
> +    moduleFiles :: [ Path ],
> +    extraFileModules :: [ Module ],
> +  } -> {
> +    module :: Module,
> +    type :: Type,

Maybe a link in the documentation to this pull request, because it gives plenty of examples?
