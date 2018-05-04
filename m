From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: init at 0.4.6
Date: Fri, 04 May 2018 12:01:54 +0000
Message-ID: <39968.rc186061389@nixpkgs.nixlore.dev>
In-Reply-To: <39968.patch.cf09900bbcca@nixpkgs.nixlore.dev>
References: <39968@nixpkgs.nixlore.dev> <39968.patch.cf09900bbcca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39968#discussion_r186061389
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xidlehook/default.nix b/pkgs/tools/X11/xidlehook/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "0.4.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "jD91mZM2";
> +    repo = "xidlehook";
> +    rev = version;
> +
> +    sha256 = "0mj02w959h0sr8b2r3l54dqn4j3y88xdr434y3jyfqd371kg0i39";

I am getting another hash here:
```
unpacking source archive /build/0.4.5.tar.gz
fixed-output derivation produced path '/nix/store/f78zppjisrw0chk8dmx3vifqrwzkshql-source' with sha256 hash '1jdy85sh7w8drcahx33swqwnv2ik7rpxl0hc07waxw3iwwk63m66' instead of the expected hash '0mj02w959h0sr8b2r3l54dqn4j3y88xdr434y3jyfqd371kg0i39'
```
