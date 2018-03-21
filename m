From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.face_recognition: init at 1.2.1
Date: Wed, 21 Mar 2018 15:45:21 +0000
Message-ID: <37566.rc176131823@nixpkgs.nixlore.dev>
In-Reply-To: <37566.patch.c26864122d7c@nixpkgs.nixlore.dev>
References: <37566@nixpkgs.nixlore.dev> <37566.patch.c26864122d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37566#discussion_r176131823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/face_recognition_models/default.nix b/pkgs/development/python-modules/face_recognition_models/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  # no module named `tests`
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://pypi.python.org/pypi/face_recognition_models;
> +    license = licenses.cc0;
> +    maintainers = with maintainers; [ ma27 ];
> +  };

`description` missing
