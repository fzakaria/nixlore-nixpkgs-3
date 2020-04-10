From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaternion: update, libquotient: init
Date: Fri, 10 Apr 2020 06:45:14 +0000
Message-ID: <84160.rc406626679@nixpkgs.nixlore.dev>
In-Reply-To: <84160.r391279510@nixpkgs.nixlore.dev>
References: <84160@nixpkgs.nixlore.dev> <84160.r391279510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84160#discussion_r406626679
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libQuotient/default.nix b/pkgs/development/libraries/libQuotient/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0gkwr3yw6k2m0j8cc085b5p2q788rf5nhp1p5hc5d55pc7mci2qs";
> +  };
> +
> +  buildInputs = [ qtbase qtmultimedia ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
