From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lefthook: init at 0.6.3
Date: Sun, 22 Sep 2019 16:28:44 +0000
Message-ID: <69233.rc326909140@nixpkgs.nixlore.dev>
In-Reply-To: <69233.patch.b8952db4cf0d@nixpkgs.nixlore.dev>
References: <69233@nixpkgs.nixlore.dev> <69233.patch.b8952db4cf0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69233#discussion_r326909140
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/version-control/lefthook/default.nix b/pkgs/development/tools/version-control/lefthook/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "lefthook";
> +  version = "0.6.3";
> +
> +  goPackagePath = "github.com/Arkweid/lefthook";

`goPackagePath` is not necessary for `buildGoModule`
```suggestion
```
