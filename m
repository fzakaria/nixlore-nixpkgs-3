From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Tue, 20 Nov 2018 13:26:51 +0000
Message-ID: <50834.rc235000267@nixpkgs.nixlore.dev>
In-Reply-To: <50834.rc234998934@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev> <50834.rc234998934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#discussion_r235000267
X-GitHub-Login: pmiddend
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

There are tests. I'm not sure what you're implying. The tests seem to run, too. No need for `checkInputs` apparently.
