From: "pop" <pop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] container-linux-config-transpiler: init at 0.4.1
Date: Wed, 19 Jul 2017 06:44:26 +0000
Message-ID: <27486.rc128164409@nixpkgs.nixlore.dev>
In-Reply-To: <27486.rc128162084@nixpkgs.nixlore.dev>
References: <27486@nixpkgs.nixlore.dev> <27486.rc128162084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27486#discussion_r128164409
X-GitHub-Login: pop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ct/default.nix b/pkgs/development/tools/ct/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rm $bin/bin/tools
> +  '';
> +
> +  meta = {
> +    description = "Convert a Container Linux Config into Ignition";
> +    license = licenses.asl20;
> +    homepage = https://github.com/coreos/container-linux-config-transpiler;
> +    maintainers = with maintainers; [offline];

Oops, that comes from copy-pasting some old stuff. Thanks for the commit @Mic92, I'll add myself to the maintainers.
