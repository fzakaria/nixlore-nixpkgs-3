From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] run: init at 0.7.0
Date: Mon, 06 Jan 2020 16:02:31 +0000
Message-ID: <77081.rc363357954@nixpkgs.nixlore.dev>
In-Reply-To: <77081.patch.22622e99a369@nixpkgs.nixlore.dev>
References: <77081@nixpkgs.nixlore.dev> <77081.patch.22622e99a369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77081#discussion_r363357954
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/run/default.nix b/pkgs/development/tools/run/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "0365nvsqrlagrp08sifbdk3rgy7r4hmp3sx5zhizamadfcj2fsv6";
> +  };
> +
> +  modSha256 = "0s2lw9q5jskj41jqr8bv5w45pkrp2s0yfd2hgjgsd0q4ifm07k7s";
> +
> +  meta = with stdenv.lib; {
> +    description = "Easily manage and invoke small scripts and wrappers";
> +    homepage    = https://github.com/TekWizely/run;

```suggestion
    homepage    = "https://github.com/TekWizely/run";
```
