From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivid: init at 0.4.0
Date: Sun, 16 Dec 2018 01:33:07 +0000
Message-ID: <51709.rc241965350@nixpkgs.nixlore.dev>
In-Reply-To: <51709.rc241965336@nixpkgs.nixlore.dev>
References: <51709@nixpkgs.nixlore.dev> <51709.rc241965336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51709#discussion_r241965350
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vivid/default.nix b/pkgs/tools/misc/vivid/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A generator for LS_COLORS with support for multiple color themes";
> +    homepage = https://github.com/sharkdp/vivid;
> +    license = with licenses; [ asl20 /* or */ mit ];
> +    maintainers = [ maintainers.dtzWill ];
> +    platforms = platforms.linux;

```
platforms = platforms.unix;
```
