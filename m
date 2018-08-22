From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] radare2: 2.7.0 -> 2.8.0, radare2-cutter: 1.6 -> 1.7, refactor
Date: Wed, 22 Aug 2018 10:47:12 +0000
Message-ID: <44650.rc211909610@nixpkgs.nixlore.dev>
In-Reply-To: <44650.patch.dc8cae21a822@nixpkgs.nixlore.dev>
References: <44650@nixpkgs.nixlore.dev> <44650.patch.dc8cae21a822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44650#discussion_r211909610
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
> @@ -15,66 +16,94 @@ assert pythonBindings -> python != null;
> [...]
> +    gittap = "2.8.0-118-gb0547831f";
> +    gittip = "b0547831f127b7357e3c93bc43933482a4d6213b";
> +    rev = "b0547831f127b7357e3c93bc43933482a4d6213b";
> +    version = "2018-08-07";
> +    sha256 = "1ix42kipd1aayb494ajbxawzc1cwikm9fxk343d1kchxx4a30a1m";
> +    cs_tip = "782ea67e17a391ca0d3faafdc365b335a1a8930a";
> +    cs_sha256 = "1maww4ir78a193pm3f8lr2kdkizi7rywn68ffa65ipyr7j4pl6i4";
> +  };

Please test & merge
