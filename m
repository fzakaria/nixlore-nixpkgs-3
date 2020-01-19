From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flux_led: init at v0.22
Date: Sun, 19 Jan 2020 20:58:14 +0000
Message-ID: <78013.rc368322220@nixpkgs.nixlore.dev>
In-Reply-To: <78013.patch.0150bcf6493a@nixpkgs.nixlore.dev>
References: <78013@nixpkgs.nixlore.dev> <78013.patch.0150bcf6493a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78013#discussion_r368322220
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flux-led/default.nix b/pkgs/development/python-modules/flux-led/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Danielhiversen";
> +    repo = "flux_led";
> +    rev = version;
> +    sha256 = "1zgajlkhclyrqhkmivna4ha2lyvfpk5929s042gy59p7mzpkvjx7";
> +  };
> +
> +  doCheck = true;

default for buildPythonPackage
```suggestion
```
