From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: init at 0.0.3
Date: Sat, 23 Mar 2019 19:36:57 +0000
Message-ID: <56867.rc268406913@nixpkgs.nixlore.dev>
In-Reply-To: <56867.patch.4b006ce90951@nixpkgs.nixlore.dev>
References: <56867@nixpkgs.nixlore.dev> <56867.patch.4b006ce90951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56867#discussion_r268406913
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bazelisk/default.nix b/pkgs/development/tools/bazelisk/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  name = "bazelisk-${version}";

```suggestion
  pname = "bazelisk";
```
