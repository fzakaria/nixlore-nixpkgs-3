From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ffmpeg-python: init at 0.2.0
Date: Wed, 04 Dec 2019 20:36:04 +0000
Message-ID: <73194.rc353968972@nixpkgs.nixlore.dev>
In-Reply-To: <73194.patch.327b6b51cec3@nixpkgs.nixlore.dev>
References: <73194@nixpkgs.nixlore.dev> <73194.patch.327b6b51cec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73194#discussion_r353968972
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpeg-python/default.nix b/pkgs/development/python-modules/ffmpeg-python/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "ffmpeg-python";
> +  version = "0.2.0";
> +
> +  src = fetchPypi {
> +    sha256 = "09s19kvgc4f0g05z3xjj8w15xcwbabmv3j0i1vppii978srms8k5";
> +    inherit pname version;
> +  };

looks like tests aren't packaged, do you mind checking this out from github?
