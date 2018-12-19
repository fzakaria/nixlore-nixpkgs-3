From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mlt: 6.10.0 -> 6.12.0
Date: Wed, 19 Dec 2018 09:37:01 +0000
Message-ID: <51370.rc242846905@nixpkgs.nixlore.dev>
In-Reply-To: <51370.patch.bce556c4c8c2@nixpkgs.nixlore.dev>
References: <51370@nixpkgs.nixlore.dev> <51370.patch.bce556c4c8c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51370#discussion_r242846905
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mlt/default.nix b/pkgs/development/libraries/mlt/default.nix
> @@ -6,13 +6,13 @@
> [...]
>      owner = "mltframework";
>      repo = "mlt";
>      rev = "v${version}";
> -    sha256 = "0ki86yslr5ywa6sz8pjrgd9a4rn2rr4mss2zkmqi7pq8prgsm1fr";
> +    sha256 = "0pzm3mjbbdl2rkbswgyfkx552xlxh2qrwzsi2a4dicfr92rfgq6w";
>    };
>  
>    buildInputs = [

At least `makeWrapper` and `pkgconfig` should be into `nativeBuildInputs`
