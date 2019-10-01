From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.qds_sdk: init at 1.12.0
Date: Tue, 01 Oct 2019 13:54:14 +0000
Message-ID: <70055.rc330070252@nixpkgs.nixlore.dev>
In-Reply-To: <70055.rc329566373@nixpkgs.nixlore.dev>
References: <70055@nixpkgs.nixlore.dev> <70055.rc329566373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70055#discussion_r330070252
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qds_sdk/default.nix b/pkgs/development/python-modules/qds_sdk/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "qds_sdk";
> +    sha256 = "113qrfz165sqcbndgdpvr4q7p08bdfw53sh1wrkvip8g2cngh6p3";
> +  };
> +
> +  # No tests available
> +  doCheck = true;

Resolving this as dupe of https://github.com/NixOS/nixpkgs/pull/70055#discussion_r330065091.
