From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] container-linux-config-transpiler: init at 0.4.1
Date: Wed, 19 Jul 2017 06:26:40 +0000
Message-ID: <27486.rc128162084@nixpkgs.nixlore.dev>
In-Reply-To: <27486.patch.62a725f353b1@nixpkgs.nixlore.dev>
References: <27486@nixpkgs.nixlore.dev> <27486.patch.62a725f353b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27486#discussion_r128162084
X-GitHub-Login: Mic92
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

Did `offline` agreed to this? If not, you can also add yourself as maintainer.
