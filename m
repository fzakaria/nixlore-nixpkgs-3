From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirage: init at 0.5.1
Date: Fri, 03 Jul 2020 23:52:55 +0000
Message-ID: <84150.rc449720932@nixpkgs.nixlore.dev>
In-Reply-To: <84150.patch.fa027d9287b2@nixpkgs.nixlore.dev>
References: <84150@nixpkgs.nixlore.dev> <84150.patch.fa027d9287b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84150#discussion_r449720932
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mirage/default.nix b/pkgs/applications/networking/instant-messengers/mirage/default.nix
> @@ -0,0 +1,56 @@
> +{ stdenv, lib, mkDerivation, fetchFromGitHub

unused
```suggestion
{ lib, mkDerivation, fetchFromGitHub
```
