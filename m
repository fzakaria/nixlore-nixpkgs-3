From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdns-cli: init at 0.0.5
Date: Wed, 13 Nov 2019 07:53:30 +0000
Message-ID: <73313.rc345610007@nixpkgs.nixlore.dev>
In-Reply-To: <73313.patch.65a9f34ea46d@nixpkgs.nixlore.dev>
References: <73313@nixpkgs.nixlore.dev> <73313.patch.65a9f34ea46d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73313#discussion_r345610007
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tdns-cli/default.nix b/pkgs/tools/networking/tdns-cli/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchFromGitHub, rustPlatform }:

usually a newline between attr set argument, and expression
```suggestion
{ stdenv, fetchFromGitHub, rustPlatform }:

```
