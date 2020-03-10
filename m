From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] symmetrica: 2.0 -> 3.0.1
Date: Tue, 10 Mar 2020 16:29:33 +0000
Message-ID: <82239.rc390446523@nixpkgs.nixlore.dev>
In-Reply-To: <82239.patch.1a6b1fb32ac8@nixpkgs.nixlore.dev>
References: <82239@nixpkgs.nixlore.dev> <82239.patch.1a6b1fb32ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82239#discussion_r390446523
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/symmetrica/default.nix b/pkgs/applications/science/math/symmetrica/default.nix
> @@ -1,62 +1,36 @@
> [...]
> -    license = stdenv.lib.licenses.publicDomain;
> -    maintainers = [stdenv.lib.maintainers.raskin];
> -    platforms = stdenv.lib.platforms.unix;
> -    homepage = http://www.algorithm.uni-bayreuth.de/en/research/SYMMETRICA/index.html;
> +    license = licenses.isc;
> +    maintainers = with maintainers; [raskin timokau];
> +    platforms = platforms.unix;
> +    homepage = https://gitlab.com/sagemath/symmetrica;

```suggestion
    homepage = "https://gitlab.com/sagemath/symmetrica";
```
