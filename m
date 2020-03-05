From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.batchgenerators: init at 0.19.7
Date: Thu, 05 Mar 2020 23:40:27 +0000
Message-ID: <81739.rc388628690@nixpkgs.nixlore.dev>
In-Reply-To: <81739.patch.1b4bb4405000@nixpkgs.nixlore.dev>
References: <81739@nixpkgs.nixlore.dev> <81739.patch.1b4bb4405000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81739#discussion_r388628690
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/threadpoolctl/default.nix b/pkgs/development/python-modules/threadpoolctl/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "joblib";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "16z4n82f004i4l1jw6qrzazda1m6v2yjnpqlp71ipa8mzy9kw7dw";
> +  };
> +
> +  nativeBuildInputs = [ flit ];

`format = "flit";` brings this in for you
```suggestion
```
