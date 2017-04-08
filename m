From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buku: 2.8 -> 2.9
Date: Sat, 08 Apr 2017 10:11:04 +0000
Message-ID: <24730.rc110515189@nixpkgs.nixlore.dev>
In-Reply-To: <24730.rc110515039@nixpkgs.nixlore.dev>
References: <24730@nixpkgs.nixlore.dev> <24730.rc110515039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24730#discussion_r110515189
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/buku/default.nix b/pkgs/applications/misc/buku/default.nix
> @@ -31,7 +32,7 @@ with pythonPackages; buildPythonApplication rec {
>      homepage = https://github.com/jarun/Buku;
>      license = licenses.gpl3;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ matthiasbeyer ];
> +    maintainers = with maintainers; [ matthiasbeyer infinisil ];

Well I'd like this package to stay up-to-date, so I guess that's okay 😉. I just got up and running with my NixOS installation and I also intend to contribute much more in the future :D
