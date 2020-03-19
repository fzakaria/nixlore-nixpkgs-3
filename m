From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passh: init at 2020-03-18
Date: Thu, 19 Mar 2020 03:22:52 +0000
Message-ID: <82289.rc394769486@nixpkgs.nixlore.dev>
In-Reply-To: <82289.rc394601166@nixpkgs.nixlore.dev>
References: <82289@nixpkgs.nixlore.dev> <82289.rc394601166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82289#discussion_r394769486
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/passh/default.nix b/pkgs/tools/networking/passh/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    mkdir -p $out/bin
> +    cp passh $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/clarkwang/passh";
> +    description = "sshpass alternative for non-interactive ssh auth";
> +    license = licenses.unfree; # Author does not set a license

@grahamc the author kindly licensed it as GPLv3, we're good to go!
