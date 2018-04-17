From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: fix CVE-2018-6951
Date: Tue, 17 Apr 2018 10:02:02 +0000
Message-ID: <39045.rc182019226@nixpkgs.nixlore.dev>
In-Reply-To: <39045.rc182004858@nixpkgs.nixlore.dev>
References: <39045@nixpkgs.nixlore.dev> <39045.rc182004858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39045#discussion_r182019226
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gnupatch/default.nix b/pkgs/tools/text/gnupatch/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>      sha256 = "1zfqy4rdcy279vwn2z1kbv19dcfw25d2aqy9nzvdkq5bjzd0nqdc";
>    };
>  
> +  patches = fetchurl {
> +    name = "CVE-2018-6951.patch";
> +    url = "https://git.savannah.gnu.org/cgit/patch.git/patch/?id=f290f48a621867084884bfff87f8093c15195e6a";
> +    sha256 = "0289g8ihyiqdxw4p3zkal7ivbpy4dp5s31x2vy9ajw67q0694ywa";
> +  };

Done.
