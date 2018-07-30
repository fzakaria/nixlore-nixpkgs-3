From: "ngortheone" <ngortheone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fluent-logger: init at 0.9.3
Date: Mon, 30 Jul 2018 20:27:35 +0000
Message-ID: <44236.rc206309909@nixpkgs.nixlore.dev>
In-Reply-To: <44236.rc206308795@nixpkgs.nixlore.dev>
References: <44236@nixpkgs.nixlore.dev> <44236.rc206308795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44236#discussion_r206309909
X-GitHub-Login: ngortheone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fluent-logger/default.nix b/pkgs/development/python-modules/fluent-logger/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  # Tests fail because absent in package
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A structured logger for Fluentd (Python)";
> +    homepage = https://github.com/fluent/fluent-logger-python;
> +    license = licenses.asl20;
> +  };

@dotlambda I'd prefer not to, unless it is absolutely required. I am not a python expert, I am just adding missing dependency for my project.
