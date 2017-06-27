From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python-gflags: 2.0 -> 3.1.1
Date: Tue, 27 Jun 2017 17:35:17 +0000
Message-ID: <26858.rc124343701@nixpkgs.nixlore.dev>
In-Reply-To: <26858.rc124108868@nixpkgs.nixlore.dev>
References: <26858@nixpkgs.nixlore.dev> <26858.rc124108868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26858#discussion_r124343701
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gflags/default.nix b/pkgs/development/python-modules/gflags/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  name = "gflags-${version}";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "python-gflags";
> +    sha256 = "0qvcizlz6r4511kl4jlg6fr34y1ka956dr2jj1q0qcklr94n9zxa";
> +  };
> +  propagatedBuildInputs = [ six pytest ];

oh, oversight.
