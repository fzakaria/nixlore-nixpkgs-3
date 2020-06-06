From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] convos: init at 4.22
Date: Sat, 06 Jun 2020 19:16:33 +0000
Message-ID: <88940.rc436293473@nixpkgs.nixlore.dev>
In-Reply-To: <88940.rc436247814@nixpkgs.nixlore.dev>
References: <88940@nixpkgs.nixlore.dev> <88940.rc436247814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88940#discussion_r436293473
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/convos/default.nix b/pkgs/applications/networking/irc/convos/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    cp -vR templates $out/templates
> +    cp cpanfile $out/cpanfile
> +
> +    wrapProgram $out/bin/convos --set MOJO_HOME $out
> +  '';
> +
> +  meta = {
> +    homepage = "https://convos.by";

Updated
