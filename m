From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gallery-dl: init at 1.8.2
Date: Sat, 27 Apr 2019 23:42:39 +0000
Message-ID: <60322.rc279171876@nixpkgs.nixlore.dev>
In-Reply-To: <60322.patch.f8628b920229@nixpkgs.nixlore.dev>
References: <60322@nixpkgs.nixlore.dev> <60322.patch.f8628b920229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60322#discussion_r279171876
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gallery-dl/default.nix b/pkgs/applications/misc/gallery-dl/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    inherit pname version;
> +    sha256 = "6c5995b7d24dfaae7bdf71b9261e5044b01adbd5d5302aaff9ac4a30bbceedb6";
> +  };
> +
> +  doCheck = false;
> +  propagatedBuildInputs = with python3Packages; [ requests ];
> +
> +    meta = {

Please align this back 2 spaces
