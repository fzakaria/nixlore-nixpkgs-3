From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aws-xray-daemon-V3.0.0 | awx-xray-daemon: init at V3.0.0
Date: Mon, 22 Apr 2019 03:39:27 +0000
Message-ID: <53565.rc277199495@nixpkgs.nixlore.dev>
In-Reply-To: <53565.patch.44da7a16fe33@nixpkgs.nixlore.dev>
References: <53565@nixpkgs.nixlore.dev> <53565.patch.44da7a16fe33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53565#discussion_r277199495
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/aws-xray-daemon/default.nix b/pkgs/tools/networking/aws-xray-daemon/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  goDeps = ./deps.nix;
> +
> +  meta = {
> +    homepage = "https://docs.aws.amazon.com/xray/latest/devguide/xray-daemon.html";
> +    description = "aws X-RAY daemon.";
> +    license = stdenv.lib.licenses.asl20;
> +  };
> +}

missing final newline
