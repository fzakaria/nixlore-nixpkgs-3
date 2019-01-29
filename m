From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pythonparser: init at 1.3
Date: Tue, 29 Jan 2019 05:54:02 +0000
Message-ID: <54231.rc251699516@nixpkgs.nixlore.dev>
In-Reply-To: <54231.rc251197378@nixpkgs.nixlore.dev>
References: <54231@nixpkgs.nixlore.dev> <54231.rc251197378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54231#discussion_r251699516
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonparser/default.nix b/pkgs/development/python-modules/pythonparser/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    regex
> +  ];
> +
> +  meta = {
> +    description = "A Python parser intended for use in tooling";
> +    homepage = https://m-labs.hk/pythonparser;

✓
