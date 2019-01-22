From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grandalf: init at 0.6
Date: Tue, 22 Jan 2019 02:10:03 +0000
Message-ID: <54403.rc249621647@nixpkgs.nixlore.dev>
In-Reply-To: <54403.rc249390593@nixpkgs.nixlore.dev>
References: <54403@nixpkgs.nixlore.dev> <54403.rc249390593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54403#discussion_r249621647
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grandalf/default.nix b/pkgs/development/python-modules/grandalf/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  # tests are not packaged as part of the source distribution
> +  # however setup.py requires these dependencies
> +  checkInputs = [ pytest pytestrunner ];
> +
> +  meta = with lib; {
> +    description = "Grandalf is a python package made for experimentations with graphs and drawing algorithms";

Done.
