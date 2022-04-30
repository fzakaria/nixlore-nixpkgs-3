From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/languagetool-http: added services.languageToolHttp option
Date: Sat, 30 Apr 2022 11:10:32 +0000
Message-ID: <84115.rc862343957@nixpkgs.nixlore.dev>
In-Reply-To: <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev> <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115#discussion_r862343957
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
> @@ -0,0 +1,47 @@
> [...]
> +in
> +{
> +  options.services.languageToolHttp = {
> +    enable = mkEnableOption "the LanguagTool http server";
> +    allowBrowserPluginAccess = mkEnableOption "access from the browser plugin";
> +    settings = mkOption {
> +      description = ''
> +        Contents of the configuration file.

Please link to specification. After a very quick look at the github project I didn't see anything about it.
