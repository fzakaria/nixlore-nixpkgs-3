From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Thu, 30 Sep 2021 08:16:13 +0000
Message-ID: <59999.rc719168357@nixpkgs.nixlore.dev>
In-Reply-To: <59999.patch.076a4b662cd7@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.patch.076a4b662cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r719168357
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/swt/default.nix b/pkgs/development/libraries/java/swt/default.nix
> @@ -1,73 +1,146 @@
> [...]
>    '';
>  
>    meta = with lib; {
> -    homepage = "http://www.eclipse.org/swt/";
> -    description = "An widget toolkit for Java to access the user-interface facilities of the operating systems on which it is implemented";
> +    homepage = "https://www.eclipse.org/swt/";
> +    description = ''
> +      An widget toolkit for Java to access the user-interface facilities of

```suggestion
      A widget toolkit for Java to access the user-interface facilities of
```
