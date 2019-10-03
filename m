From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SPAdes: init at 3.13.1
Date: Thu, 03 Oct 2019 08:52:41 +0000
Message-ID: <63082.rc330928723@nixpkgs.nixlore.dev>
In-Reply-To: <63082.patch.69e480b36c1c@nixpkgs.nixlore.dev>
References: <63082@nixpkgs.nixlore.dev> <63082.patch.69e480b36c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63082#discussion_r330928723
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/spades/default.nix b/pkgs/applications/science/biology/spades/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sourceRoot=''${sourceRoot}/src
> +    echo Source root reset to ''${sourceRoot}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "St. Petersburg genome assembler: assembly toolkit containing various assembly pipelines";
> +    license = licenses.gpl2;
> +    homepage = http://cab.spbu.ru/software/spades/;

```suggestion
    homepage = "http://cab.spbu.ru/software/spades/";
```
