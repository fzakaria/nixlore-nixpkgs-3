From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keybase,kbfs,keybase-gui: 5.3.1 -> 5.4.2
Date: Wed, 29 Apr 2020 13:27:35 +0000
Message-ID: <86185.rc417312753@nixpkgs.nixlore.dev>
In-Reply-To: <86185.rc416473434@nixpkgs.nixlore.dev>
References: <86185@nixpkgs.nixlore.dev> <86185.rc416473434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86185#discussion_r417312753
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
> @@ -4,16 +4,16 @@
> [...]
>    pname = "keybase-gui";
> -  version = "5.3.1"; # Find latest version from https://prerelease.keybase.io/deb/dists/stable/main/binary-amd64/Packages
> +  version = "5.4.2"; # Find latest version from https://prerelease.keybase.io/deb/dists/stable/main/binary-amd64/Packages
>  
>    src = fetchurl {
>      url = "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version + "-" + versionSuffix}_amd64.deb";
> -    sha256 = "00k1xg27arbqpa836c55fhkxjvjbhjgkf6jqzprjzz76zksfdcx4";
> +    sha256 = "fac7adf20e43e1a23d757bf7ac7a9011ee7a15388ddbc1faa735959473d5331a";

I pushed an amendment updating the encoding to base64, and I only now realize you wrote base **32**. How odd.
