From: "maximedenes" <maximedenes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.macpack: init at 1.0.3
Date: Thu, 12 Apr 2018 07:07:09 +0000
Message-ID: <38807.rc180982966@nixpkgs.nixlore.dev>
In-Reply-To: <38807.rc180971562@nixpkgs.nixlore.dev>
References: <38807@nixpkgs.nixlore.dev> <38807.rc180971562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38807#discussion_r180982966
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/macpack/default.nix b/pkgs/development/python-modules/macpack/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0xa1ybrkjkbymjw0wrk9x2w03jck5z3330f5ns1g29hlv5yr7h83";
> +  };
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Makes a macOS binary redistributable by searching the dependency tree and copying/patching non-system libraries.";

Fixed, thanks!
