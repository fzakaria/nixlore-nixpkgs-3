From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] google-cloud-speech: init at 0.30.0
Date: Wed, 20 Dec 2017 12:53:04 +0000
Message-ID: <32890.rc158015153@nixpkgs.nixlore.dev>
In-Reply-To: <32890.patch.16726319325f@nixpkgs.nixlore.dev>
References: <32890@nixpkgs.nixlore.dev> <32890.patch.16726319325f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32890#discussion_r158015153
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google_api_core/default.nix b/pkgs/development/python-modules/google_api_core/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchPypi {
> +    pname = "google-api-core";
> +    inherit version;
> +    sha256 = "0qmjswj079w7q7zbnh8p4n2r3f831wymm9hfdlc7zfrini7184xv";
> +  };
> +
> +  propagatedBuildInputs = [ google_auth protobuf googleapis_common_protos requests grpcio ];
> +  buildInputs = [ setuptools mock pytest ];

checkInputs
