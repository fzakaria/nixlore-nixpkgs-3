From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nottetris2: init at 2.0
Date: Thu, 21 May 2020 12:38:34 +0000
Message-ID: <87028.rc428625808@nixpkgs.nixlore.dev>
In-Reply-To: <87028.patch.29d026699b33@nixpkgs.nixlore.dev>
References: <87028@nixpkgs.nixlore.dev> <87028.patch.29d026699b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87028#discussion_r428625808
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nottetris2/default.nix b/pkgs/games/nottetris2/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    chmod +x $out/bin/${pname}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "It's like Tetris, but it's not";
> +    platforms = platforms.linux;
> +    license = licenses.wtfpl;
> +    downloadPage = "https://stabyourself.net/nottetris2/";

feel free to add `maintainers = [ lib.maintainers.yorickvp ];`
