From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deskew: init at 1.25
Date: Sun, 25 Nov 2018 15:29:05 +0000
Message-ID: <51011.rc236077699@nixpkgs.nixlore.dev>
In-Reply-To: <51011.patch.e883866fbd2c@nixpkgs.nixlore.dev>
References: <51011@nixpkgs.nixlore.dev> <51011.patch.e883866fbd2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51011#discussion_r236077699
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/deskew/default.nix b/pkgs/applications/graphics/deskew/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    install -Dt $out/bin Bin/*
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A command line tool for deskewing scanned text documents.";

```suggestion
    description = "A command line tool for deskewing scanned text documents";
```
:p
