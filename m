From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Mon, 19 Oct 2020 15:05:02 +0000
Message-ID: <85810.rc507827839@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.ca9a626d5424@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.ca9a626d5424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r507827839
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyevmasm/default.nix b/pkgs/development/python-modules/pyevmasm/default.nix
> @@ -0,0 +1,28 @@
> +{ buildPythonPackage
> +, fetchFromGitHub
> +, future
> +, lib

Usually ``lib`` is at the top, before ``buildPythonPackage``
