From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex2jar: init at 2.0
Date: Fri, 22 May 2020 13:39:25 +0000
Message-ID: <88425.rc429251314@nixpkgs.nixlore.dev>
In-Reply-To: <88425.rc428006384@nixpkgs.nixlore.dev>
References: <88425@nixpkgs.nixlore.dev> <88425.rc428006384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88425#discussion_r429251314
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/dex2jar/default.nix b/pkgs/development/tools/java/dex2jar/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      makeWrapper $i $bin/$n
> +    done
> +  '';
> +
> +  meta = {
> +    homepage = https://sourceforge.net/projects/dex2jar/;
> +    description = "Tools to work with android .dex and java .class files";
> +

`platforms` too, please, if you want Hydra to build this.
