From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{aadict,,globre,pxml}: init at 0.2.3, 0.1.5, 0.2.13 respectively
Date: Mon, 13 Apr 2020 01:12:06 +0000
Message-ID: <84973.rc407277132@nixpkgs.nixlore.dev>
In-Reply-To: <84973.rc407271718@nixpkgs.nixlore.dev>
References: <84973@nixpkgs.nixlore.dev> <84973.rc407271718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84973#discussion_r407277132
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pxml/default.nix b/pkgs/development/python-modules/pxml/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0c9zzfv6ciyf9qm7556wil45xxgykg1cj8isp1b88gimwcb2hxg4";
> +  };
> +
> +  propagatedBuildInputs = [ blessings six ];
> +  checkInputs = [ nose coverage ];
> +
> +  # `python setup.py test` has no skip option??

done.
