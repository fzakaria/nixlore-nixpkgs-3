From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-format: init at 0.6.0
Date: Sun, 03 Nov 2019 10:26:30 +0000
Message-ID: <72010.rc341844786@nixpkgs.nixlore.dev>
In-Reply-To: <72010.rc340984464@nixpkgs.nixlore.dev>
References: <72010@nixpkgs.nixlore.dev> <72010.rc340984464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72010#discussion_r341844786
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cmake-format/default.nix b/pkgs/development/tools/cmake-format/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, flake8
> +, jinja2
> +, pylint
> +, pyyaml
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "cmake_format";

I changed the `pname` to `cmake-format`.
