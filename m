From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoipupdate: Init at 4.1.5
Date: Sun, 17 Nov 2019 19:22:55 +0000
Message-ID: <73578.rc347154064@nixpkgs.nixlore.dev>
In-Reply-To: <73578.patch.bc7f7cd1b52a@nixpkgs.nixlore.dev>
References: <73578@nixpkgs.nixlore.dev> <73578.patch.bc7f7cd1b52a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73578#discussion_r347154064
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/geoipupdate/default.nix b/pkgs/applications/misc/geoipupdate/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:

common to have a newline here
```suggestion
{ stdenv, buildGoModule, fetchFromGitHub }:

```
