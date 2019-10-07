From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia: init at 2.1_beta5
Date: Mon, 07 Oct 2019 03:29:27 +0000
Message-ID: <70389.rc331836049@nixpkgs.nixlore.dev>
In-Reply-To: <70389@nixpkgs.nixlore.dev>
References: <70389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70389#discussion_r331836049
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/essentia/default.nix b/pkgs/development/libraries/essentia/default.nix
> @@ -40,6 +41,8 @@ stdenv.mkDerivation rec {
>    };
>    patches = [
>      (fetchpatch {
> +      # Make waf use ${PREFIX} to install examples - otherwise, our build fail

```suggestion
      # Make waf use ${PREFIX} to install examples - otherwise, our build fails
```
