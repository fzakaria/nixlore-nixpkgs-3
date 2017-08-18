From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpy: init at 1.7.7
Date: Fri, 18 Aug 2017 19:03:16 +0000
Message-ID: <28172.rc134033225@nixpkgs.nixlore.dev>
In-Reply-To: <28172.rc134027291@nixpkgs.nixlore.dev>
References: <28172@nixpkgs.nixlore.dev> <28172.rc134027291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28172#discussion_r134033225
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpy/default.nix b/pkgs/development/python-modules/gpy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  propagatedBuildInputs = [ numpy scipy six paramz ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Gaussian process framework in Python";
> +    homepage = https://sheffieldml.github.io/GPy;
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ bcdarwin ];

Oh nevermind, didn't realize it was python.
