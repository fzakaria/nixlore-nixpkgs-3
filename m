From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbill: init at 2.1
Date: Thu, 16 May 2019 11:20:10 +0000
Message-ID: <61548.rc284658423@nixpkgs.nixlore.dev>
In-Reply-To: <61548.patch.e96fcff1278d@nixpkgs.nixlore.dev>
References: <61548@nixpkgs.nixlore.dev> <61548.patch.e96fcff1278d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61548#discussion_r284658423
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xbill/default.nix b/pkgs/games/xbill/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchurl {
> +    url = "http://www.xbill.org/download/xbill-2.1.tar.gz";
> +    sha256 = "13b08lli2gvppmvyhy0xs8cbjbkvrn4b87302mx0pxrdrvqzzz8f";
> +  };
> +
> +  meta = with stdenv; {
> +    description = "Protect a computer network from getting infected.";
> +    homepage = http://www.xbill.org/;

```suggestion
    homepage = "http://www.xbill.org/";
```
