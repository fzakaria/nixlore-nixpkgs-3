From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thonny: init at 3.0.0b3
Date: Fri, 31 Aug 2018 03:58:16 +0000
Message-ID: <45632.rc214239577@nixpkgs.nixlore.dev>
In-Reply-To: <45632.patch.bfb14fbe7203@nixpkgs.nixlore.dev>
References: <45632@nixpkgs.nixlore.dev> <45632.patch.bfb14fbe7203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45632#discussion_r214239577
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/thonny/default.nix b/pkgs/applications/editors/thonny/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, fetchFromBitbucket, python3 }:

Does the author of this package specify python3 only? If not, can you please make it generic in the python version? The specific version can be specified in `top-level/all-packages.nix`
