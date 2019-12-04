From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] komodo-python-dbgp: init at 11.0
Date: Wed, 04 Dec 2019 15:05:38 +0000
Message-ID: <69148.rc353796696@nixpkgs.nixlore.dev>
In-Reply-To: <69148.patch.6ed6b8ea8259@nixpkgs.nixlore.dev>
References: <69148@nixpkgs.nixlore.dev> <69148.patch.6ed6b8ea8259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69148#discussion_r353796696
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/komodo-python-dbgp/default.nix b/pkgs/development/tools/komodo-python-dbgp/default.nix
> @@ -0,0 +1,23 @@
> +{
> +  stdenv,
> +  fetchFromGitHub,

I believe `fetchFromGitHub` is irrelevant now.

```diff
-{
-  stdenv,
-  fetchFromGitHub,
-  pythonPackages
-}:
+{ stdenv, pythonPackages }:
```
