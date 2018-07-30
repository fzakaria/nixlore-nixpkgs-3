From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fluent-logger: init at 0.9.3
Date: Mon, 30 Jul 2018 17:27:29 +0000
Message-ID: <44236.rc206256369@nixpkgs.nixlore.dev>
In-Reply-To: <44236.patch.a32ba6651bdc@nixpkgs.nixlore.dev>
References: <44236@nixpkgs.nixlore.dev> <44236.patch.a32ba6651bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44236#discussion_r206256369
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fluent-logger/default.nix b/pkgs/development/python-modules/fluent-logger/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +      sha256 = "09vii0iclfq6vhz37xyybksq9m3538hkr7z40sz2dlpf2rkg98mg";
> +    };
> +    propagatedBuildInputs = [ msgpack ];
> +    doCheck = false;
> +    meta = {
> +      description = "A structured logger for Fluentd (Python)";
> +      homepage = "https://github.com/fluent/fluent-logger-python";
> +    };

`license` is missing
