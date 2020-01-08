From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zplugin:init at 2.3
Date: Wed, 08 Jan 2020 03:00:05 +0000
Message-ID: <73764.rc364046264@nixpkgs.nixlore.dev>
In-Reply-To: <73764.patch.e949b2709980@nixpkgs.nixlore.dev>
References: <73764@nixpkgs.nixlore.dev> <73764.patch.e949b2709980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73764#discussion_r364046264
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zplugin/default.nix b/pkgs/shells/zsh/zplugin/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenvNoCC, lib, fetchFromGitHub }:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "zplugin";
> +  version = "2.3";

```suggestion
  version = "2.3";

```
