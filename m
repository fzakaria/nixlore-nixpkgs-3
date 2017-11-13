From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment: 0.21.10 -> 0.22.0
Date: Mon, 13 Nov 2017 00:21:55 +0000
Message-ID: <31532.rc150430499@nixpkgs.nixlore.dev>
In-Reply-To: <31532.rc150427746@nixpkgs.nixlore.dev>
References: <31532@nixpkgs.nixlore.dev> <31532.rc150427746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31532#discussion_r150430499
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/enlightenment/enlightenment.nix b/pkgs/desktops/enlightenment/enlightenment.nix
> @@ -1,48 +1,53 @@
> [...]
> -    mv $CPUFREQ_DIRPATH/freqset $CPUFREQ_DIRPATH/e_freqset
> -    ln -sv $CPUFREQ_DIRPATH/e_freqset $out/bin/e_freqset
> -    ln -sv /run/wrappers/bin/e_freqset $CPUFREQ_DIRPATH/freqset
> -  '';
> -
>    meta = with stdenv.lib; {
>      description = "The Compositing Window Manager and Desktop Shell";
>      homepage = http://enlightenment.org/;

Fixed.
