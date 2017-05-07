From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch_kopf: 1.5.7 -> 2.1.1
Date: Sun, 07 May 2017 06:44:56 +0000
Message-ID: <25555.rc115135478@nixpkgs.nixlore.dev>
In-Reply-To: <25555.patch.91d25ba1bd9e@nixpkgs.nixlore.dev>
References: <25555@nixpkgs.nixlore.dev> <25555.patch.91d25ba1bd9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25555#discussion_r115135478
X-GitHub-Login: Mic92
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

does this also needs to be back-ported?
