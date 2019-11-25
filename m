From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipscan: init at 3.6.2
Date: Mon, 25 Nov 2019 22:56:11 +0000
Message-ID: <74209.rc350466001@nixpkgs.nixlore.dev>
In-Reply-To: <74209.rc350457750@nixpkgs.nixlore.dev>
References: <74209@nixpkgs.nixlore.dev> <74209.rc350457750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74209#discussion_r350466001
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ipscan/default.nix b/pkgs/tools/security/ipscan/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  passthru.jar = jar;
> +
> +  meta = with stdenv.lib; {
> +    description = "Fast and friendly network scanner";
> +    homepage = https://angryip.org;
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;

Ah, I see you what you meant now (restrict the platforms further), done.
