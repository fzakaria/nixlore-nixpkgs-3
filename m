From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pepper: init at 0.5.0
Date: Thu, 09 Mar 2017 09:53:20 +0000
Message-ID: <23640.rc105124289@nixpkgs.nixlore.dev>
In-Reply-To: <23640.rc105097979@nixpkgs.nixlore.dev>
References: <23640@nixpkgs.nixlore.dev> <23640.rc105097979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23640#discussion_r105124289
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/salt/pepper/default.nix b/pkgs/tools/admin/salt/pepper/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    url = "https://github.com/saltstack/pepper/releases/download/${version}/${name}.tar.gz";
> +    sha256 = "0gf4v5y1kp16i1na4c9qw7cgrpsh21p8ldv9r6b8gdwcxzadxbck";
> +  };
> +
> +  meta = {
> +    description = "A CLI front-end to a running salt-api system";
> +    homepage = https://github.com/saltstack/pepper;
> +    license = lib.licenses.asl20;

@Mic92 @FRidh Sorry to bother you both with this again but I am wondering if `salt-pepper` is not a better name for the attribute in all-packages. I am not sure what is the most idiomatic between `pepper`, `salt_pepper` or `salt-pepper`. The executable is named 'pepper' and the python package is named 'salt-pepper'.
