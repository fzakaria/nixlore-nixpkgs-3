From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo-python: init at 0.0.15
Date: Thu, 26 Sep 2019 09:28:34 +0000
Message-ID: <69433.rc328522146@nixpkgs.nixlore.dev>
In-Reply-To: <69433.rc328391214@nixpkgs.nixlore.dev>
References: <69433@nixpkgs.nixlore.dev> <69433.rc328391214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69433#discussion_r328522146
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    inherit pname version;
> +    sha256 = "12s5lv2n02an8nscspv8s1gknh593l7mqljqvxpnbkzfjf6icfvc";
> +  };
> +
> +  propagatedBuildInputs = [
> +    click
> +    ecdsa
> +    fido2

Is changed locally, will be pushed once the failing test is solved.
