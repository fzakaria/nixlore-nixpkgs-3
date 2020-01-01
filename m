From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.junitparser: init at 1.4.1
Date: Wed, 01 Jan 2020 19:00:19 +0000
Message-ID: <76658.rc362337930@nixpkgs.nixlore.dev>
In-Reply-To: <76658.rc361871432@nixpkgs.nixlore.dev>
References: <76658@nixpkgs.nixlore.dev> <76658.rc361871432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76658#discussion_r362337930
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/junitparser/default.nix b/pkgs/development/python-modules/junitparser/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = version;
> +    sha256 = "16xwayr0rbp7xdg7bzmyf8s7al0dhkbmkcnil66ax7r8bznp5lmp";
> +  };
> +
> +  propagatedBuildInputs = [ future ];
> +
> +  checkPhase = ''
> +    python test.py

@jonringer fixed, thanks!
