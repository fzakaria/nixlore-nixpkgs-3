From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devtodo: init at 0.1.20
Date: Wed, 04 Oct 2017 17:53:01 +0000
Message-ID: <30090.rc142743576@nixpkgs.nixlore.dev>
In-Reply-To: <30090@nixpkgs.nixlore.dev>
References: <30090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30090#discussion_r142743576
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devtodo1/default.nix b/pkgs/development/tools/devtodo1/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  buildInputs = [ stdenv readline ncurses ];
> +
> +  meta = {
> +    homepage = http://swapoff.org/devtodo1.html;
> +    description = "A hierarchical command-line task manager";
> +    license = stdenv.lib.licenses.gpl2;
> +    maintainers = [ stdenv.lib.maintainers.woffs ];
> +  };

Add platforms.
