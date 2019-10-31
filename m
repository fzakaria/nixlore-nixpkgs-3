From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] WIP: Windows cross compilation via LLVM
Date: Thu, 31 Oct 2019 14:49:37 +0000
Message-ID: <72366.rc341181968@nixpkgs.nixlore.dev>
In-Reply-To: <72366.patch.59e2be0ce2b5@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev> <72366.patch.59e2be0ce2b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366#discussion_r341181968
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/sdks/default.nix b/pkgs/os-specific/windows/sdks/default.nix
> @@ -0,0 +1,264 @@
> +{ stdenvNoCC, fetchurl, lib, config, msitools, unzip, static ? false }:
> +
> +#if !(config.microsoftVisualStudioLicenseAccepted or false)
> +if false

?
