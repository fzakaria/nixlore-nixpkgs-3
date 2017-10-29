From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update bpython to 0.17
Date: Sun, 29 Oct 2017 11:01:06 +0000
Message-ID: <30922.rc147577657@nixpkgs.nixlore.dev>
In-Reply-To: <30922.patch.978a9ba0cd64@nixpkgs.nixlore.dev>
References: <30922@nixpkgs.nixlore.dev> <30922.patch.978a9ba0cd64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30922#discussion_r147577657
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bpython/default.nix b/pkgs/development/python-modules/bpython/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A fancy curses interface to the Python interactive interpreter";
> +    homepage = "https://bpython-interpreter.org/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ flokli ];
> +    platforms = platforms.all;

platforms needs to be removed.
