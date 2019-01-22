From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grandalf: init at 0.6
Date: Tue, 22 Jan 2019 02:13:10 +0000
Message-ID: <54403.rc249622025@nixpkgs.nixlore.dev>
In-Reply-To: <54403.patch.ad7c305faca9@nixpkgs.nixlore.dev>
References: <54403@nixpkgs.nixlore.dev> <54403.patch.ad7c305faca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54403#discussion_r249622025
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grandalf/default.nix b/pkgs/development/python-modules/grandalf/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "0.6";
> +
> +  # fetch from github to acquire tests
> +  src = fetchFromGitHub {
> +    owner = "bdcht";
> +    repo = "grandalf";
> +    rev = "v${version}";
> +    sha256 = "1f1l288sqna0bca7dwwvyw7wzg9b2613g6vc0g0vfngm7k75b2jg";

How come this hash is smaller and also different from the sha256sum hashes?
