From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: init module
Date: Sat, 18 Jan 2020 16:21:04 +0000
Message-ID: <77830.rc368234942@nixpkgs.nixlore.dev>
In-Reply-To: <77830.rc368226232@nixpkgs.nixlore.dev>
References: <77830@nixpkgs.nixlore.dev> <77830.rc368226232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77830#discussion_r368234942
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -0,0 +1,290 @@
> [...]
> +      example = "*               @ALL               8";
> +      description = ''
> +        Access Control Lists: see <link xlink:href="https://www.dokuwiki.org/acl"/>
> +        Mutually exclusive with services.dokuwiki.aclFile
> +      '';
> +    };
> +
> +    aclFile = mkOption {

@1000101 yeah, that is a good point... 
@mmahut or @Infinisil... any opinion on this?
