From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: sign kernel modules; add security.enforceModuleSignature option
Date: Tue, 01 May 2018 15:07:06 +0000
Message-ID: <39286.rc185243656@nixpkgs.nixlore.dev>
In-Reply-To: <39286.patch.8f706aeea66e@nixpkgs.nixlore.dev>
References: <39286@nixpkgs.nixlore.dev> <39286.patch.8f706aeea66e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39286#discussion_r185243656
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kernel-signed-modules.nix b/nixos/tests/kernel-signed-modules.nix
> @@ -0,0 +1,23 @@
> +import ./make-test.nix ({ pkgs, ...} : {

I think we want this file in release.nix so that it is run by Hydra.
