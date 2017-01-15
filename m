From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-crecord: init at 20161216.0
Date: Sun, 15 Jan 2017 13:31:14 +0000
Message-ID: <21903.rc96137870@nixpkgs.nixlore.dev>
In-Reply-To: <21903.rc96137747@nixpkgs.nixlore.dev>
References: <21903@nixpkgs.nixlore.dev> <21903.rc96137747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21903#discussion_r96137870
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-crecord/default.nix b/pkgs/applications/version-management/git-crecord/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "andrewshadura";
> +    repo = "git-crecord";
> +    rev = version;
> +    sha256 = "0v3y90zi43myyi4k7q3892dcrbyi9dn2q6xgk12nw9db9zil269i";
> +  };
> +
> +  propagatedBuildInputs = with pythonPackages; [ docutils ];

Hm. Maybe I made some typo somewhere and misread the error message, sorry! Thank you very much for your effort!
