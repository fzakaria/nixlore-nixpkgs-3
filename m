From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-open: init at 1.3.0
Date: Sat, 15 Apr 2017 19:35:01 +0000
Message-ID: <24938.rc111671797@nixpkgs.nixlore.dev>
In-Reply-To: <24938.patch.cb624198e8a0@nixpkgs.nixlore.dev>
References: <24938@nixpkgs.nixlore.dev> <24938.patch.cb624198e8a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24938#discussion_r111671797
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-open/default.nix b/pkgs/applications/version-management/git-and-tools/git-open/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    cp git-open $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/paulirish/git-open;
> +    description = "Open the GitHub page or website for a repository in your browser";
> +    license = licenses.mit;
> +    platforms = platforms.all;

Do you want to maintain this package?
