From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd: init at 0.5.0
Date: Fri, 26 Apr 2019 04:53:21 +0000
Message-ID: <60241.rc278808002@nixpkgs.nixlore.dev>
In-Reply-To: <60241.patch.3679d1b17e1e@nixpkgs.nixlore.dev>
References: <60241@nixpkgs.nixlore.dev> <60241.patch.3679d1b17e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60241#discussion_r278808002
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sd/default.nix b/pkgs/tools/text/sd/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Intuitive find & replace CLI (sed alternative)";
> +    homepage = https://github.com/chmln/sd;
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = [ maintainers.apaul1729 ];

Please add yourself to `maintainers/maintainer-list.nix`, sorted alphabetically.
