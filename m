From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vim plugins n grammar
Date: Wed, 05 Oct 2016 09:22:46 +0000
Message-ID: <19244.rc81932553@nixpkgs.nixlore.dev>
In-Reply-To: <19244.rc81919486@nixpkgs.nixlore.dev>
References: <19244@nixpkgs.nixlore.dev> <19244.rc81919486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19244#discussion_r81932553
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/languagetool/default.nix b/pkgs/tools/text/languagetool/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    done
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://languagetool.org";
> +    license = licenses.lgpg21Plus;
> +    maintainers = with maintainers; [ edwtjo ];
> +    descrption = "A proofreading program for English, French German, Polish, ad more.";

Also dot at the end
