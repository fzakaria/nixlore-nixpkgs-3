From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: 1.8.3 -> 1.8.4
Date: Thu, 25 Apr 2019 02:11:05 +0000
Message-ID: <60189.rc278376348@nixpkgs.nixlore.dev>
In-Reply-To: <60189.patch.030efbb1d81f@nixpkgs.nixlore.dev>
References: <60189@nixpkgs.nixlore.dev> <60189.patch.030efbb1d81f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60189#discussion_r278376348
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
> @@ -10,11 +10,11 @@ let
>  in stdenv.mkDerivation rec {
>    pname = "msmtp";
>    name = "${pname}-${version}";

As I have just learned, you don't have to set this as long as pname and version are set.
