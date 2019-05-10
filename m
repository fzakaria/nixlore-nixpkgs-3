From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackertyper: init at 1.1
Date: Fri, 10 May 2019 10:42:42 +0000
Message-ID: <56401.rc282834320@nixpkgs.nixlore.dev>
In-Reply-To: <56401.rc281543708@nixpkgs.nixlore.dev>
References: <56401@nixpkgs.nixlore.dev> <56401.rc281543708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56401#discussion_r282834320
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hackertyper/default.nix b/pkgs/tools/misc/hackertyper/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/hackertyper -v
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A C rewrite of hackertyper.net";
> +    homepage = https://github.com/Hurricane996/Hackertyper;

Done, @Lassulus . I think this RFC is a good idea.
