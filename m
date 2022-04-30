From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/languagetool-http: added services.languageToolHttp option
Date: Sat, 30 Apr 2022 11:27:31 +0000
Message-ID: <84115.rc862345385@nixpkgs.nixlore.dev>
In-Reply-To: <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev> <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115#discussion_r862345385
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
> @@ -0,0 +1,47 @@
> [...]
> +    settings = mkOption {
> +      description = ''
> +        Contents of the configuration file.
> +      '';
> +      inherit (format) type;
> +      default = { };
> +    };
> +    args = mkOption {

What is the relationship of command line augments to configuration file? Are they configuring the same thing? Is there overlap? When do you use command line arguments vs settings?

Please include link to documentation for possible arguments and their purpose.
