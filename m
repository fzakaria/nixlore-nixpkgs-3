From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dash: init at 1.3.0
Date: Thu, 19 Sep 2019 18:21:01 +0000
Message-ID: <69110.rc326317963@nixpkgs.nixlore.dev>
In-Reply-To: <69110.patch.43a6a2082637@nixpkgs.nixlore.dev>
References: <69110@nixpkgs.nixlore.dev> <69110.patch.43a6a2082637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69110#discussion_r326317963
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-table/default.nix b/pkgs/development/python-modules/dash-table/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit version;
> +    pname = "dash_table";
> +    sha256 = "ca6855dcf95136f19e0ab273c48caf8a5529f2a614bbc5ae02c04e5d0284db33";
> +  };
> +
> +  doCheck = false; # module tests depend on dash, dash depends on this package
> +
> +  propagatedBuildInputs = [];

same comment about empty propagatedBuildInputs
