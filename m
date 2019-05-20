From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package some DNS security tools
Date: Mon, 20 May 2019 11:42:52 +0000
Message-ID: <61714.rc285549094@nixpkgs.nixlore.dev>
In-Reply-To: <61714.rc285425341@nixpkgs.nixlore.dev>
References: <61714@nixpkgs.nixlore.dev> <61714.rc285425341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61714#discussion_r285549094
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dnsenum/default.nix b/pkgs/tools/security/dnsenum/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    install -vD dnsenum.pl $out/bin/dnsenum
> +    install -vD dns.txt -t $out/share
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/fwaeytens/dnsenum;
> +    description = "A tool to enumerate DNS information";
> +    maintainers = [ maintainers.globin ];

Original work from his PR. I'll add myself too and rewrite those commits so @globin appears as co-author as suggested above :)
