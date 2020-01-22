From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] h: init at 1.0.0
Date: Wed, 22 Jan 2020 09:08:53 +0000
Message-ID: <78017.rc369439758@nixpkgs.nixlore.dev>
In-Reply-To: <78017.patch.6729a0910550@nixpkgs.nixlore.dev>
References: <78017@nixpkgs.nixlore.dev> <78017.patch.6729a0910550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78017#discussion_r369439758
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/h/default.nix b/pkgs/tools/misc/h/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, makeWrapper, ruby }:

```suggestion
{ stdenv, fetchFromGitHub, makeWrapper, ruby }:

```
