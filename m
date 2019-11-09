From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-custodian: init at 0.8.45.1
Date: Sat, 09 Nov 2019 16:48:47 +0000
Message-ID: <72325.rc344452267@nixpkgs.nixlore.dev>
In-Reply-To: <72325.rc344000229@nixpkgs.nixlore.dev>
References: <72325@nixpkgs.nixlore.dev> <72325.rc344000229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72325#discussion_r344452267
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cloud-custodian/default.nix b/pkgs/tools/networking/cloud-custodian/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    jsonschema
> +    pyyaml
> +    tabulate
> +    urllib3
> +  ];
> +
> +  # Requires tox, many packages, and network access
> +  doCheck = false;

Applied.

@GrahamcOfBorg build cloud-custodian
