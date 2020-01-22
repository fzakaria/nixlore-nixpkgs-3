From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] package etesync-dav
Date: Wed, 22 Jan 2020 03:48:56 +0000
Message-ID: <76886.rc369358922@nixpkgs.nixlore.dev>
In-Reply-To: <76886.patch.66ee18cbce30@nixpkgs.nixlore.dev>
References: <76886@nixpkgs.nixlore.dev> <76886.patch.66ee18cbce30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76886#discussion_r369358922
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscrypt/default.nix b/pkgs/development/python-modules/pyscrypt/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    ${python.interpreter} tests/run-tests-hash.py
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ricmoo/pyscrypt/";
> +    description = "Pure-Python implementation of Scrypt PBKDF and scrypt file format library";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

add yourself as maintainer
