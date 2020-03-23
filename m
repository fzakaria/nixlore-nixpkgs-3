From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opuslib: init at 3.0.3
Date: Mon, 23 Mar 2020 17:04:49 +0000
Message-ID: <83221.rc396610585@nixpkgs.nixlore.dev>
In-Reply-To: <83221.patch.d625a6a64fa8@nixpkgs.nixlore.dev>
References: <83221@nixpkgs.nixlore.dev> <83221.patch.d625a6a64fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83221#discussion_r396610585
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opuslib/default.nix b/pkgs/development/python-modules/opuslib/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    })
> +  ];
> +
> +  checkInputs = [ nose ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Python bindings to the libopus, IETF low-delay audio codec";
> +    license = licenses.bsd3;

please add a homepage
