From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloaty: init at 2016.11.16
Date: Thu, 17 Nov 2016 20:13:10 +0000
Message-ID: <20263.rc88536788@nixpkgs.nixlore.dev>
In-Reply-To: <20263.patch.a0b7ce3ac6cf@nixpkgs.nixlore.dev>
References: <20263@nixpkgs.nixlore.dev> <20263.patch.a0b7ce3ac6cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20263#discussion_r88536788
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bloaty/default.nix b/pkgs/development/tools/bloaty/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "a size profiler for binaries";
> +    homepage = https://github.com/google/bloaty;
> +    license = licenses.asl20;
> +    platforms = platforms.unix;
> +    maintainer = dtzWill;

Should be `maintainers = [ maintainers.dtzWill ];`
