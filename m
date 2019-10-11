From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] truvari: init at 1.3.2
Date: Fri, 11 Oct 2019 20:14:24 +0000
Message-ID: <70877.rc334157972@nixpkgs.nixlore.dev>
In-Reply-To: <70877.rc333813855@nixpkgs.nixlore.dev>
References: <70877@nixpkgs.nixlore.dev> <70877.rc333813855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70877#discussion_r334157972
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvcf/default.nix b/pkgs/development/python-modules/pyvcf/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    extension = "tar.gz";
> +    sha256 = "1ngryr12d3izmhmwplc46xhyj9i7yhrpm90xnsd2578p7m8p5n79";
> +  };
> +
> +  doCheck = false;

The tests needed some missing test files. They are only on the github repository, so I switched to that instead of using PyPi.
