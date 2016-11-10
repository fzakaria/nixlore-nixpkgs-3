From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vndr: init at 20161110-cf8678f
Date: Thu, 10 Nov 2016 21:01:49 +0000
Message-ID: <20318.rc87484616@nixpkgs.nixlore.dev>
In-Reply-To: <20318.patch.f4bed1e06ebf@nixpkgs.nixlore.dev>
References: <20318@nixpkgs.nixlore.dev> <20318.patch.f4bed1e06ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20318#discussion_r87484616
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vndr/default.nix b/pkgs/development/tools/vndr/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "1fbrpdpfir05hqj1dr8rxw8hnjkhl0xbzncxkva56508vyyzbxcs";
> +  };
> +
> +  meta = {
> +    description = "Stupid golang vendoring tool, inspired by docker vendor script";
> +    homepage = "https://github.com/LK4D4/vndr";
> +    maintainers = with stdenv.lib.maintainers; [ vdemeester ];
> +    licence = stdenv.lib.licenses.asl20;

I think you can drop the `stdenv` from both of these.
