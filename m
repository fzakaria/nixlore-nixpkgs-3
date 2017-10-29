From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update bpython to 0.17
Date: Sun, 29 Oct 2017 11:01:11 +0000
Message-ID: <30922.rc147577658@nixpkgs.nixlore.dev>
In-Reply-To: <30922.patch.11bba268fe88@nixpkgs.nixlore.dev>
References: <30922@nixpkgs.nixlore.dev> <30922.patch.11bba268fe88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30922#discussion_r147577658
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curtsies/default.nix b/pkgs/development/python-modules/curtsies/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Curses-like terminal wrapper, with colored strings!";
> +    homepage = https://pypi.python.org/pypi/curtsies;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ flokli ];
> +    platforms = platforms.all;

platforms needs to be removed.
