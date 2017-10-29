From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update bpython to 0.17
Date: Sun, 29 Oct 2017 11:01:16 +0000
Message-ID: <30922.rc147577661@nixpkgs.nixlore.dev>
In-Reply-To: <30922.patch.208e5c99c46f@nixpkgs.nixlore.dev>
References: <30922@nixpkgs.nixlore.dev> <30922.patch.208e5c99c46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30922#discussion_r147577661
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyte/default.nix b/pkgs/development/python-modules/pyte/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Simple VTXXX-compatible linux terminal emulator";
> +    homepage = https://github.com/selectel/pyte;
> +    license = licenses.lgpl3;
> +    maintainers = with maintainers; [ flokli ];
> +    platforms = platforms.all;

platforms needs to be removed.
