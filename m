From: "indium114" <indium114@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Sat, 14 Nov 2026 21:06:11 +0000
Message-ID: <573087.rc4575647564@nixpkgs.nixlore.dev>
In-Reply-To: <573087.r5907159672@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev> <573087.r5907159672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#discussion_r4575647564
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114210611.UvKGErT4cHnnpB1zi56hu8IQspSv_1m6EM6ky15LK9w@z>

> diff --git a/pkgs/by-name/sa/sable-next-unwrapped/package.nix b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  pname = "sable-next-unwrapped";
> +  version = "2.3.8";

```suggestion
  version = "2.3.9";
```
