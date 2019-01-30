From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2016-05-31 -> 1.1
Date: Wed, 30 Jan 2019 08:14:53 +0000
Message-ID: <54813.rc252151475@nixpkgs.nixlore.dev>
In-Reply-To: <54813.patch.98ff153a958b@nixpkgs.nixlore.dev>
References: <54813@nixpkgs.nixlore.dev> <54813.patch.98ff153a958b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54813#discussion_r252151475
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docker-py/default.nix b/pkgs/development/python-modules/docker-py/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    six
> +    requests
> +    websocket_client
> +    docker_pycreds
> +  ];
> +
> +  meta = {
> +    description = "Python library for the Docker Remote API.";

```suggestion
    description = "Python library for the Docker Remote API";
```
See https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes.
