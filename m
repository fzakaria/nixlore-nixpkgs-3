From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-repo-updater: init at 0.5
Date: Sat, 18 May 2019 13:12:14 +0000
Message-ID: <61266.rc285341950@nixpkgs.nixlore.dev>
In-Reply-To: <61266.patch.329731f231e1@nixpkgs.nixlore.dev>
References: <61266@nixpkgs.nixlore.dev> <61266.patch.329731f231e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61266#discussion_r285341950
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-repo-updater/default.nix b/pkgs/development/tools/git-repo-updater/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, python37Packages }:
> +
> +python37Packages.buildPythonApplication rec {

```suggestion
buildPythonApplication rec {
```
