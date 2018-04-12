From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-openid: init at 2.2.5
Date: Thu, 12 Apr 2018 12:15:14 +0000
Message-ID: <38788.rc181059004@nixpkgs.nixlore.dev>
In-Reply-To: <38788.patch.61fbe4689fdd@nixpkgs.nixlore.dev>
References: <38788@nixpkgs.nixlore.dev> <38788.patch.61fbe4689fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38788#discussion_r181059004
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-openid/default.nix b/pkgs/development/python-modules/python-openid/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    nosetests
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Adds openid support to flask applications";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ timokau ];
> +    homepage = https://pythonhosted.org/Flask-OpenID/;

wrong homepage
