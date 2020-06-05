From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat: rewrite module
Date: Fri, 05 Jun 2020 00:36:05 +0000
Message-ID: <84377.rc435629726@nixpkgs.nixlore.dev>
In-Reply-To: <84377.rc434346636@nixpkgs.nixlore.dev>
References: <84377@nixpkgs.nixlore.dev> <84377.rc434346636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84377#discussion_r435629726
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tomcat/default.nix b/nixos/modules/services/web-servers/tomcat/default.nix
> @@ -0,0 +1,554 @@
> [...]
> +            />
> +          ''}
> +          ${hostOpts.extraConfig}
> +        </Host>
> +      ''
> +  ;
> +
> +  serverXmlFile = pkgs.writeText "server.xml" ''

I'll have to give that a try. Thanks @Mic92!
