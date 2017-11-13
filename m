From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotty: init at 0.4.0-RC1
Date: Mon, 13 Nov 2017 13:13:41 +0000
Message-ID: <31478.rc150534209@nixpkgs.nixlore.dev>
In-Reply-To: <31478.rc150240359@nixpkgs.nixlore.dev>
References: <31478@nixpkgs.nixlore.dev> <31478.rc150240359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31478#discussion_r150534209
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala/dotty.nix b/pkgs/development/compilers/scala/dotty.nix
> @@ -0,0 +1,43 @@
> [...]
> +        continue
> +      fi
> +
> +      wrapProgram $p --set JAVA_HOME ${jre}
> +    done    
> +  '';
> +
> +  meta = {

Ok
