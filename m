From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.colormath: init at 3.0.0
Date: Mon, 06 Jan 2020 22:50:52 +0000
Message-ID: <76962.rc363520860@nixpkgs.nixlore.dev>
In-Reply-To: <76962.patch.4793e84b09a6@nixpkgs.nixlore.dev>
References: <76962@nixpkgs.nixlore.dev> <76962.patch.4793e84b09a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76962#discussion_r363520860
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colormath/default.nix b/pkgs/development/python-modules/colormath/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "gtaylor";
> +    rev = "3.0.0";
> +    repo = "python-colormath";
> +    sha256 = "1nqf5wy8ikx2g684khzvjc4iagkslmbsxxwilbv4jpaznr9lahdl";
> +  };
> +
> +  # Are there no tests?

comment no longer makes sense :)
```suggestion
```
