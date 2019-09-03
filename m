From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-pipedrive: init at 0.4.0
Date: Tue, 03 Sep 2019 09:01:46 +0000
Message-ID: <67946.rc320164279@nixpkgs.nixlore.dev>
In-Reply-To: <67946.patch.0a7905ce74b1@nixpkgs.nixlore.dev>
References: <67946@nixpkgs.nixlore.dev> <67946.patch.0a7905ce74b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67946#discussion_r320164279
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-pipedrive/default.nix b/pkgs/development/python-modules/python-pipedrive/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [ httplib2 ];
> +
> +  doCheck = false; # Tests are not provided.
> +
> +  meta = with stdenv.lib; {
> +    description = "Python library for interacting with the pipedrive.com API";
> +    homepage = "https://github.com/jscott1989/python-pipedrive";
> +    license = licenses.unfree;

Opened https://github.com/jscott1989/python-pipedrive/issues/18.
