From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.face_recognition: init at 1.2.1
Date: Wed, 21 Mar 2018 15:45:04 +0000
Message-ID: <37566.rc176131726@nixpkgs.nixlore.dev>
In-Reply-To: <37566.patch.c26864122d7c@nixpkgs.nixlore.dev>
References: <37566@nixpkgs.nixlore.dev> <37566.patch.c26864122d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37566#discussion_r176131726
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/face_recognition_models/default.nix b/pkgs/development/python-modules/face_recognition_models/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "1kwnv3qpy5bhspk780bkyg8jd9n5f6p91ja6sjlwk1wcm00d56xp";
> +  };
> +
> +  # no module named `tests`
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://pypi.python.org/pypi/face_recognition_models;

https://github.com/ageitgey/face_recognition_models
