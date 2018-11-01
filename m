From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexpand: init at 2017-05-12
Date: Thu, 01 Nov 2018 12:08:48 +0000
Message-ID: <49554.rc230021195@nixpkgs.nixlore.dev>
In-Reply-To: <49554.patch.bbe1da7aa9fc@nixpkgs.nixlore.dev>
References: <49554@nixpkgs.nixlore.dev> <49554.patch.bbe1da7aa9fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49554#discussion_r230021195
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kexpand/default.nix b/pkgs/development/tools/kexpand/default.nix
> @@ -0,0 +1,18 @@
> +{ buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "kexpand-2017-05-12";

```suggestion
  name = "kexpand-unstable-2017-05-12";
```
https://nixos.org/nixpkgs/manual/#sec-package-naming
