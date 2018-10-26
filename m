From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmrconfig: init at 2018-10-20
Date: Fri, 26 Oct 2018 17:46:55 +0000
Message-ID: <49052.rc228611943@nixpkgs.nixlore.dev>
In-Reply-To: <49052.rc228548680@nixpkgs.nixlore.dev>
References: <49052@nixpkgs.nixlore.dev> <49052.rc228548680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49052#discussion_r228611943
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmrconfig/default.nix b/pkgs/applications/misc/dmrconfig/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    libusb1 systemd
> +  ];
> +
> +  preConfigure = ''
> +    substituteInPlace Makefile                                                 \

I don't know, because it's pretty? :smile: 

I'll change it.
