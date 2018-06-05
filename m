From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.typing-extensions: init at 3.6.5
Date: Tue, 05 Jun 2018 07:20:05 +0000
Message-ID: <40983.rc192969739@nixpkgs.nixlore.dev>
In-Reply-To: <40983.patch.7a91b25dd9ff@nixpkgs.nixlore.dev>
References: <40983@nixpkgs.nixlore.dev> <40983.patch.7a91b25dd9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40983#discussion_r192969739
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-extensions/default.nix b/pkgs/development/python-modules/typing-extensions/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    ${python.interpreter} -m unittest discover
> +  '';
> +
> +  meta = with lib; {
> +    description = "Backported and Experimental Type Hints for Python 3.5+";
> +    homepage = https://github.com/python/typing;
> +    license = licenses.psfl;
> +    maintainers = with lib.maintainers; [ pmiddend ];

no `lib`
