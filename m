From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Thu, 22 Nov 2018 04:58:33 +0000
Message-ID: <50834.rc235602117@nixpkgs.nixlore.dev>
In-Reply-To: <50834.rc234998934@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev> <50834.rc234998934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#discussion_r235602117
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/pyca/default.nix b/pkgs/applications/video/pyca/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  propagatedBuildInputs = [
> +    pycurl
> +    dateutil
> +    configobj
> +    sqlalchemy
> +    sdnotify
> +    flask
> +  ];

Not implying anything. ```buildPythonApplication``` will run tests by default but in many cases there aren't any distributed with the sources so I wanted to check if this was a case of "running all tests, there just happens to be none" or "tests are actually running".

So :+1: from here!
