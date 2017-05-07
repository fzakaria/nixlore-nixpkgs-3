From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylogPlugins: Add and update plugins
Date: Sun, 07 May 2017 15:33:57 +0000
Message-ID: <25557.rc115146284@nixpkgs.nixlore.dev>
In-Reply-To: <25557.rc115135219@nixpkgs.nixlore.dev>
References: <25557@nixpkgs.nixlore.dev> <25557.rc115135219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25557#discussion_r115146284
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graylog/plugins.nix b/pkgs/tools/misc/graylog/plugins.nix
> @@ -35,6 +35,19 @@ in {
>        description = "SSO support for Graylog through trusted HTTP headers set by load balancers or authentication proxies";
>      };
>    };
> +  internal-logs = glPlugin rec {
> +    name = "graylog-internal-logs-${version}";
> +    pluginName = "graylog-plugin-internal-logs";
> +    version = "1.0.0";
> +    src = fetchurl {

@FRidh I do not know how I could use fetchFromGitHub to fetch files released on GitHub. Is it possible to fetch the released files (not the source)?
