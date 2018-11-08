From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Thu, 08 Nov 2018 16:35:56 +0000
Message-ID: <49676.rc231969600@nixpkgs.nixlore.dev>
In-Reply-To: <49676.rc231496332@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev> <49676.rc231496332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#discussion_r231969600
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gin-config/default.nix b/pkgs/development/python-modules/gin-config/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1zqzhg8nqdqjx0sjrsrs9bpyiaqqlyihqhhy2ijrpp62x9rjllga";
> +
> +  };
> +
> +  buildInputs = [ six enum34 tensorflow ];

I wrote a separate comment already, but no, there should not be an option for it.
