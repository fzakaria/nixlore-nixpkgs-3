From: "leahneukirchen" <leahneukirchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extrace: init at 0.7
Date: Fri, 03 May 2019 08:52:55 +0000
Message-ID: <60851.rc280702565@nixpkgs.nixlore.dev>
In-Reply-To: <60851.rc280701899@nixpkgs.nixlore.dev>
References: <60851@nixpkgs.nixlore.dev> <60851.rc280701899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60851#discussion_r280702565
X-GitHub-Login: leahneukirchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/extrace/default.nix b/pkgs/os-specific/linux/extrace/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/leahneukirchen/extrace;
> +    description = "Trace exec() calls system-wide";
> +    license = with licenses; [ gpl2 bsd2 ];
> +    platforms = platforms.linux;
> +    maintainers = maintainers.leahneukirchen;

Yes, I just pushed a fix.
