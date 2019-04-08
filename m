From: "dhl" <dhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.serverlessrepo: init at 0.1.8
Date: Mon, 08 Apr 2019 08:07:13 +0000
Message-ID: <59072.rc272926777@nixpkgs.nixlore.dev>
In-Reply-To: <59072.rc272903797@nixpkgs.nixlore.dev>
References: <59072@nixpkgs.nixlore.dev> <59072.rc272903797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59072#discussion_r272926777
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serverlessrepo/default.nix b/pkgs/development/python-modules/serverlessrepo/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "serverlessrepo";
> +    inherit version;
> +    sha256 = "533389d41a51450e50cc01405ab766550170149c08e1c85b3a1559b0fab4cb25";
> +  };
> +
> +  propagatedBuildInputs = [

Fixed in https://github.com/NixOS/nixpkgs/commit/0d1ec03d1a3e70a546183e53795398ecfdbfd881#diff-09d026033975cc29501d417399d1fd94R21
