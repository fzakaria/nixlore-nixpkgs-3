From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.cadquery: init at 2.0RC0 & cq-editor: init at 0.1RC1
Date: Sun, 24 Nov 2019 03:54:30 +0000
Message-ID: <66254.rc349901727@nixpkgs.nixlore.dev>
In-Reply-To: <66254.patch.41d28d0ca4e9@nixpkgs.nixlore.dev>
References: <66254@nixpkgs.nixlore.dev> <66254.patch.41d28d0ca4e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66254#discussion_r349901727
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-qt/default.nix b/pkgs/development/python-modules/pytest-qt/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "f6ecf4b38088ae1092cbd5beeaf714516d1f81f8938626a2eac546206cdfe7fa";
> +  };
> +
> +  buildInputs = [
> +    setuptools_scm

setuptools_scm should go in nativeBuildInputs
