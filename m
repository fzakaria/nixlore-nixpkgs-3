From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Some python libraries, mostly scrapying-related
Date: Mon, 06 May 2019 19:49:09 +0000
Message-ID: <60775.rc281332205@nixpkgs.nixlore.dev>
In-Reply-To: <60775.rc280498016@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev> <60775.rc280498016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775#discussion_r281332205
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langdetect/default.nix b/pkgs/development/python-modules/langdetect/default.nix
> @@ -0,0 +1,18 @@
> +{ buildPythonPackage, fetchzip, six, lib }:
> +
> +buildPythonPackage {
> +  pname = "langdetect";
> +  version = "1.0.7";
> +  src = fetchzip {

worked
