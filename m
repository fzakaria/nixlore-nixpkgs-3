From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylogPlugins: Add and update plugins
Date: Sun, 07 May 2017 15:42:52 +0000
Message-ID: <25557.rc115146497@nixpkgs.nixlore.dev>
In-Reply-To: <25557.rc115135219@nixpkgs.nixlore.dev>
References: <25557@nixpkgs.nixlore.dev> <25557.rc115135219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25557#discussion_r115146497
X-GitHub-Login: FRidh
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

I thought you did refer to the source. You can ignore my comment.
