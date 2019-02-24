From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move ansible to python-modules and use toPythonApplication + ansible related packages
Date: Sun, 24 Feb 2019 23:04:43 +0000
Message-ID: <56323.rc259646438@nixpkgs.nixlore.dev>
In-Reply-To: <56323.rc259645348@nixpkgs.nixlore.dev>
References: <56323@nixpkgs.nixlore.dev> <56323.rc259645348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56323#discussion_r259646438
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-kernel/default.nix b/pkgs/development/python-modules/ansible-kernel/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, psutil
> +, pyyaml
> +, ansible-runner
> +, ansible
> +, python
> +}:
> +
> +let kernelSpecFile = writeText "kernel.json" (builtins.toJSON {

fixed.
