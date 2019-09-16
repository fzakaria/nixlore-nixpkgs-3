From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyocclient: init at 0.4
Date: Mon, 16 Sep 2019 13:42:01 +0000
Message-ID: <68862.rc324681546@nixpkgs.nixlore.dev>
In-Reply-To: <68862.patch.027ec624f5f6@nixpkgs.nixlore.dev>
References: <68862@nixpkgs.nixlore.dev> <68862.patch.027ec624f5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68862#discussion_r324681546
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyocclient/default.nix b/pkgs/development/python-modules/pyocclient/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    six
> +    ];
> +
> +  meta = with lib; {
> +    homepage = https://github.com/owncloud/pyocclient/;
> +    description = "Nextcloud / Owncloud library for python";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

Would you mind to ack as a maintainer for this package? We are hesitant to add any more unowned packages.
