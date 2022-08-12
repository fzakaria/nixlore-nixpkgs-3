From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/languagetool-http: added services.languageToolHttp option
Date: Fri, 12 Aug 2022 12:27:41 +0000
Message-ID: <84115.rc944413433@nixpkgs.nixlore.dev>
In-Reply-To: <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev> <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115#discussion_r944413433
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
> @@ -0,0 +1,73 @@
> [...]
> +    public = mkEnableOption ''
> +      access this server from anywhere, not only localhost.
> +      Note that it is reccomended to run this behind
> +      a HTTPS reverse proxy like apache or ngnix
> +    '';
> +    settings = mkOption {
> +      description = ''
> +        Contents of the configuration file. ${confDoc}

```suggestion
        Content of the configuration file. ${confDoc}
```
