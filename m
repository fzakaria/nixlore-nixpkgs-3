From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.robotframework-selenium2library: 1.6.0 -> 3.0.0
Date: Sun, 09 Dec 2018 00:58:13 +0000
Message-ID: <51731.rc240020909@nixpkgs.nixlore.dev>
In-Reply-To: <51731.rc240020187@nixpkgs.nixlore.dev>
References: <51731@nixpkgs.nixlore.dev> <51731.rc240020187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51731#discussion_r240020909
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/approvaltests/default.nix b/pkgs/development/python-modules/approvaltests/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "0.2.4";
> +  pname = "approvaltests";
> +
> +  # no tests included in PyPI tarball
> +  src = fetchFromGitHub {
> +    owner = "approvals";
> +    repo = "ApprovalTests.Python";
> +    rev = "${version}";

fixed
