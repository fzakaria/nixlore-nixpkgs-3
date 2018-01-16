From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pythonPackages.nipype: 0.10.0 -> 0.14.0
Date: Tue, 16 Jan 2018 08:54:21 +0000
Message-ID: <33916.rc161691437@nixpkgs.nixlore.dev>
In-Reply-To: <33916.patch.4f6283d93251@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev> <33916.patch.4f6283d93251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916#discussion_r161691437
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prov/default.nix b/pkgs/development/python-modules/prov/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    lxml
> +    networkx
> +    dateutil
> +    six
> +    pydotplus
> +    rdflib
> +  ];
> +  doCheck = false; # takes forever!

Please also add a `meta` attributes here.
