From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 2bwm: init at 0.2
Date: Thu, 30 Mar 2017 16:23:30 +0000
Message-ID: <24410.rc108972454@nixpkgs.nixlore.dev>
In-Reply-To: <24410.rc108559638@nixpkgs.nixlore.dev>
References: <24410@nixpkgs.nixlore.dev> <24410.rc108559638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24410#discussion_r108972454
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/2bwm/default.nix b/pkgs/applications/window-managers/2bwm/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  installPhase = "make install DESTDIR=$out PREFIX=\"\"";
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/venam/2bwm";
> +    description = "A fast floating WM written over the XCB library and derived from mcwm";
> +    license = stdenv.lib.licenses.mit;
> +    maintainers = with maintainers; [ sternenseemann ];

fixed.
