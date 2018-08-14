From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Tue, 14 Aug 2018 12:25:08 +0000
Message-ID: <44148.rc209930243@nixpkgs.nixlore.dev>
In-Reply-To: <44148.rc209915836@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev> <44148.rc209915836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#discussion_r209930243
X-GitHub-Login: timokau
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

Doesn't seem ideal to me and I slightly prefer wrapping `javac`, but I don't really have a better proposal.
