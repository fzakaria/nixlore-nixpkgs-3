From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.titlecase: init at 0.12.0
Date: Sat, 11 Nov 2017 15:47:31 +0000
Message-ID: <31415.rc150386414@nixpkgs.nixlore.dev>
In-Reply-To: <31415.patch.4603679bd23c@nixpkgs.nixlore.dev>
References: <31415@nixpkgs.nixlore.dev> <31415.patch.4603679bd23c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31415#discussion_r150386414
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -23280,6 +23280,24 @@ EOF
> [...]
> +    version = "0.12.0";
> +
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "0486i99wf8ssa7sgn81fn6fv6i4rhhq6n751bc740b3hzfbpmpl4";
> +    };
> +
> +    buildInputs = with self; [ nose ];

checkInputs
