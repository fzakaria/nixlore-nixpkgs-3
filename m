From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk: 8u111, 8u112 -> 8u121 [Critical security fix]
Date: Wed, 18 Jan 2017 13:31:51 +0000
Message-ID: <21968.rc96633952@nixpkgs.nixlore.dev>
In-Reply-To: <21968.rc96633256@nixpkgs.nixlore.dev>
References: <21968@nixpkgs.nixlore.dev> <21968.rc96633256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21968#discussion_r96633952
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/oraclejdk/jdk8psu-linux.nix b/pkgs/development/compilers/oraclejdk/jdk8psu-linux.nix
> @@ -1,9 +1,9 @@
>  import ./jdk-linux-base.nix {
>    productVersion = "8";
> -  patchVersion = "112";
> +  patchVersion = "121";

No. FYI, 8u77 also has no PSU.

http://www.oracle.com/technetwork/java/javase/8u-relnotes-2225394.html
