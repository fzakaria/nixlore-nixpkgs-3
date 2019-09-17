From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyocclient: init at 0.4
Date: Tue, 17 Sep 2019 09:00:59 +0000
Message-ID: <68862.rc325055862@nixpkgs.nixlore.dev>
In-Reply-To: <68862.rc324681546@nixpkgs.nixlore.dev>
References: <68862@nixpkgs.nixlore.dev> <68862.rc324681546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68862#discussion_r325055862
X-GitHub-Login: Qubasa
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

Yes I could but I won't update the package so I think it is more representative to not add a maintainer in that case
