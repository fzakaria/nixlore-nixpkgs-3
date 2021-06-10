From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fbthrift: init at 2019.06.10.00
Date: Thu, 10 Jun 2021 19:06:29 +0000
Message-ID: <63097.rc649450509@nixpkgs.nixlore.dev>
In-Reply-To: <63097.patch.eb5699449dfe@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev> <63097.patch.eb5699449dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097#discussion_r649450509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rsocket-cpp/default.nix b/pkgs/development/libraries/rsocket-cpp/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, cmake, boost, libevent, double-conversion, glog
> +, google-gflags, openssl, folly }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rsocket-cpp";
> +  version = "2019-06-13";

```suggestion
  version = "unstable-2019-06-13";
```
