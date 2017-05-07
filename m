From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch_kopf: 1.5.7 -> 2.1.1
Date: Sun, 07 May 2017 15:38:24 +0000
Message-ID: <25555.rc115146374@nixpkgs.nixlore.dev>
In-Reply-To: <25555.rc115135478@nixpkgs.nixlore.dev>
References: <25555@nixpkgs.nixlore.dev> <25555.rc115135478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25555#discussion_r115146374
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
> @@ -94,10 +94,10 @@ in {
>    elasticsearch_kopf = esPlugin rec {
>      name = "elasticsearch-kopf-${version}";
>      pluginName = "elasticsearch-kopf";
> -    version = "1.5.7";
> +    version = "2.1.1";

As elasticsearch 1.7.x is EOL (as of 2017-01-16, before the release of 17.03) I do not think a backport is needed.
