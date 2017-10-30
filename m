From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highlight: 3.39 -> 3.40
Date: Mon, 30 Oct 2017 13:40:37 +0000
Message-ID: <30968.rc147704176@nixpkgs.nixlore.dev>
In-Reply-To: <30968.patch.367a3e45fd9a@nixpkgs.nixlore.dev>
References: <30968@nixpkgs.nixlore.dev> <30968.patch.367a3e45fd9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30968#discussion_r147704176
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/highlight/default.nix b/pkgs/tools/text/highlight/default.nix
> @@ -1,14 +1,16 @@
> [...]
> -  name = "highlight-${version}";
> -  version = "3.39";
> -
> -  src = fetchurl {
> -    url = "http://www.andre-simon.de/zip/${name}.tar.bz2";
> -    sha256 = "0z8gs69sqlyis4kvl8wwdgzywi199k73kkvn1mf9pf60npvcxwj4";
> +  name = "highlight-${rev}";
> +  rev = "3.40";

please use `version` instead of `rev`.
