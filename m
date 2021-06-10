From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fbthrift: init at 2019.06.10.00
Date: Thu, 10 Jun 2021 19:04:54 +0000
Message-ID: <63097.rc649449560@nixpkgs.nixlore.dev>
In-Reply-To: <63097.patch.6b09af13597d@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev> <63097.patch.6b09af13597d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097#discussion_r649449560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wangle/default.nix b/pkgs/development/libraries/wangle/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "An open-source C++ networking library";
> +    longDescription = ''
> +      Wangle is a framework providing a set of common client/server
> +      abstractions for building services in a consistent, modular, and
> +      composable way.
> +    '';
> +    homepage = https://github.com/facebook/wangle;

```suggestion
    homepage = "https://github.com/facebook/wangle";
```
