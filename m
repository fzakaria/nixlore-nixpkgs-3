From: "jeroendehaas" <jeroendehaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dash: init at 1.3.0
Date: Fri, 20 Sep 2019 18:07:00 +0000
Message-ID: <69110.rc326743558@nixpkgs.nixlore.dev>
In-Reply-To: <69110.rc326317211@nixpkgs.nixlore.dev>
References: <69110@nixpkgs.nixlore.dev> <69110.rc326317211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69110#discussion_r326743558
X-GitHub-Login: jeroendehaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-core-components/default.nix b/pkgs/development/python-modules/dash-core-components/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit version;
> +    pname = "dash_core_components";
> +    sha256 = "910c158081c337c56c6d0a3f617a5bdb275933ffa513ea4ed2448c682650edf6";
> +  };
> +
> +  doCheck = false; # module tests depend on dash, dash depends on this package
> +
> +  propagatedBuildInputs = [];

Agreed. These have been removed
