From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.face_recognition: init at 1.2.1
Date: Wed, 21 Mar 2018 15:43:09 +0000
Message-ID: <37566.rc176130918@nixpkgs.nixlore.dev>
In-Reply-To: <37566.patch.c26864122d7c@nixpkgs.nixlore.dev>
References: <37566@nixpkgs.nixlore.dev> <37566.patch.c26864122d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37566#discussion_r176130918
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/face_recognition/default.nix b/pkgs/development/python-modules/face_recognition/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0h2bjbkh6zqn7053yjyzlqvdq7ivjjjjdnpzbczi25dmhc74v4dw";
> +  };
> +
> +  propagatedBuildInputs = [ pillow click dlib numpy face_recognition_models scipy ];
> +
> +  doCheck = false;

Reason?
