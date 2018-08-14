From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buku: 3.7 -> 3.8
Date: Tue, 14 Aug 2018 17:53:35 +0000
Message-ID: <45033.rc210045963@nixpkgs.nixlore.dev>
In-Reply-To: <45033.patch.b2b9e68d1cfa@nixpkgs.nixlore.dev>
References: <45033@nixpkgs.nixlore.dev> <45033.patch.b2b9e68d1cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45033#discussion_r210045963
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dominate/default.nix b/pkgs/development/python-modules/dominate/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "2.3.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0s9s9j9xmhkzw7apqx170fyvc0f800fd4a5jfn8xvj9k6vryd32b";
> +  };
> +
> +  doCheck = false;

Checks fail with this error for python3 only: https://gist.github.com/Infinisil/5d5d425d9b1d9eceed30ca4546382900#file-error-log-L46
