From: "jhthorsen" <jhthorsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] convos: init at 4.22
Date: Sat, 06 Jun 2020 07:40:52 +0000
Message-ID: <88940.rc436247814@nixpkgs.nixlore.dev>
In-Reply-To: <88940.patch.497ac5b423d0@nixpkgs.nixlore.dev>
References: <88940@nixpkgs.nixlore.dev> <88940.patch.497ac5b423d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88940#discussion_r436247814
X-GitHub-Login: jhthorsen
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

We just changed our domain to https://convos.chat
