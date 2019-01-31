From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyznap: init at 1.1.2
Date: Thu, 31 Jan 2019 10:14:48 +0000
Message-ID: <53563.rc252606316@nixpkgs.nixlore.dev>
In-Reply-To: <53563.patch.25ebdc186e6a@nixpkgs.nixlore.dev>
References: <53563@nixpkgs.nixlore.dev> <53563.patch.25ebdc186e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53563#discussion_r252606316
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/pyznap/default.nix b/pkgs/tools/backup/pyznap/default.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, buildPythonApplication
> +, pythonOlder

```pythonOlder``` is not used anywhere and probably should be removed from inputs.
