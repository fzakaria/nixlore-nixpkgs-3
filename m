From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluidasserts: init at 20.1.22554
Date: Thu, 16 Jan 2020 06:44:32 +0000
Message-ID: <77787.rc367253978@nixpkgs.nixlore.dev>
In-Reply-To: <77787@nixpkgs.nixlore.dev>
References: <77787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77787#discussion_r367253978
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fluidasserts/overlays/mixpanel.nix b/pkgs/development/python-modules/fluidasserts/overlays/mixpanel.nix
> @@ -0,0 +1,29 @@
> [...]
> +# Python Dependencies
> +, six
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mixpanel";
> +  version = "4.5.0";
> +

why not just add this directly to python-modules?
