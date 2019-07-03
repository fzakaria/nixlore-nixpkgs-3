From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceshelf: init at unstable-2019-07-03
Date: Wed, 03 Jul 2019 18:39:14 +0000
Message-ID: <64235.rc300103582@nixpkgs.nixlore.dev>
In-Reply-To: <64235.patch.b7a1daf2bd7b@nixpkgs.nixlore.dev>
References: <64235@nixpkgs.nixlore.dev> <64235.patch.b7a1daf2bd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64235#discussion_r300103582
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/iceshelf/default.nix b/pkgs/tools/backup/iceshelf/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, lib, fetchFromGitHub, pythonPackages, git, awscli, python }:
> +
> +pythonPackages.buildPythonApplication rec {

```suggestion
python.pkgs.buildPythonApplication rec {
```
