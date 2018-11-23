From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] singularity: 2.6.0 -> 3.0.1
Date: Fri, 23 Nov 2018 22:53:26 +0000
Message-ID: <50939.rc236024676@nixpkgs.nixlore.dev>
In-Reply-To: <50939.patch.5611397f336d@nixpkgs.nixlore.dev>
References: <50939@nixpkgs.nixlore.dev> <50939.patch.5611397f336d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50939#discussion_r236024676
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
> @@ -1,62 +1,88 @@
> [...]
>  
>    meta = with stdenv.lib; {
> -    homepage = http://singularity.lbl.gov/;
> -    description = "Designed around the notion of extreme mobility of compute and reproducible science, Singularity enables users to have full control of their operating system environment";
> -    license = "BSD license with 2 modifications";
> +    homepage = http://www.sylabs.io/;
> +    description = "Application containers for linux";
> +    license = licences.bsd3;

```suggestion
    license = licenses.bsd3;
```
