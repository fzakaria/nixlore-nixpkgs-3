From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Thu, 22 Feb 2018 23:02:20 +0000
Message-ID: <34296.rc170121183@nixpkgs.nixlore.dev>
In-Reply-To: <34296.patch.b532cc3766ac@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev> <34296.patch.b532cc3766ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#discussion_r170121183
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/misaka/default.nix b/pkgs/development/python-modules/misaka/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1yqrq3a5rracirmvk52n28nn6ckdaz897gnigv89a9gmyn87sqw7";
> +  };
> +
> +  propagatedBuildInputs = [ cffi ];
> +
> +  doCheck = false;

Why? Add a comment.
