From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Tue, 14 Aug 2018 11:43:12 +0000
Message-ID: <44148.rc209919594@nixpkgs.nixlore.dev>
In-Reply-To: <44148.rc209915836@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev> <44148.rc209915836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#discussion_r209919594
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/javacard-devkit/default.nix b/pkgs/development/compilers/javacard-devkit/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Official development kit by Oracle for programming for the Java Card platform";
> +    longDescription = ''
> +      This Java Card SDK is the official SDK made available by Oracle for programming for the Java Card platform.
> +
> +      Instructions for usage:

I don't really know, only followed the advice from https://github.com/NixOS/nixpkgs/pull/44148#discussion_r205969800 :)
