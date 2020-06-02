From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.timew-report: init at 1.0.2
Date: Tue, 02 Jun 2020 20:27:34 +0000
Message-ID: <64240.rc434155989@nixpkgs.nixlore.dev>
In-Reply-To: <64240.patch.e93cd4ee152e@nixpkgs.nixlore.dev>
References: <64240@nixpkgs.nixlore.dev> <64240.patch.e93cd4ee152e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64240#discussion_r434155989
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timew-report/default.nix b/pkgs/development/python-modules/timew-report/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ dateutil ];
> +
> +  meta = {
> +    description = "An interface for TimeWarrior report data";
> +    homepage = https://github.com/lauft/timew-report;
> +    license = lib.licenses.mit;

please add yourself as a maintainer
