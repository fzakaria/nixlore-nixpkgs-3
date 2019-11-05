From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Tue, 05 Nov 2019 19:49:00 +0000
Message-ID: <61253.rc342764712@nixpkgs.nixlore.dev>
In-Reply-To: <61253.rc340593347@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.rc340593347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r342764712
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeplabcut/default.nix b/pkgs/development/python-modules/deeplabcut/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +      tkinter
> +      wheel
> +      wxPython_4_0
> +      ]
> +      ++ lib.optional cudaSupport my_tf;
> +
> +  postPatch = ''
> +    sed -i "s/scipy~=1.1.0/scipy/" setup.py

thx
