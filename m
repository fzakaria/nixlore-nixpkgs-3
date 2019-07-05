From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazydocker: init at 0.5
Date: Fri, 05 Jul 2019 20:10:17 +0000
Message-ID: <64320.rc300787378@nixpkgs.nixlore.dev>
In-Reply-To: <64320.rc300520512@nixpkgs.nixlore.dev>
References: <64320@nixpkgs.nixlore.dev> <64320.rc300520512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64320#discussion_r300787378
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lazydocker/default.nix b/pkgs/tools/misc/lazydocker/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple terminal UI for both docker and docker-compose";
> +    homepage = https://github.com/jesseduffield/lazydocker;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ das-g ];
> +    platforms = platforms.linux ++ platforms.darwin;

Ah, OK. :+1:

That might be worth mentioning at https://nixos.org/nixpkgs/manual/#ssec-go-modules :thinking:
