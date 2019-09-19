From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dash: init at 1.3.0
Date: Thu, 19 Sep 2019 18:20:19 +0000
Message-ID: <69110.rc326317672@nixpkgs.nixlore.dev>
In-Reply-To: <69110.patch.43a6a2082637@nixpkgs.nixlore.dev>
References: <69110@nixpkgs.nixlore.dev> <69110.patch.43a6a2082637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69110#discussion_r326317672
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-renderer/default.nix b/pkgs/development/python-modules/dash-renderer/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "eca9a3ee9604f349912aa7956cdce547378937d9e9491d3bf02f719cfea278e0";
> +  };
> +
> +  doCheck = false; # depends on dash which depends on this package
> +
> +  propagatedBuildInputs = [];
> +
> +  meta = with stdenv.lib; {

and here
