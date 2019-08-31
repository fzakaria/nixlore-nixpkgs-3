From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tacacs+: init 4.0.4.28
Date: Sat, 31 Aug 2019 21:23:22 +0000
Message-ID: <64595.rc319736684@nixpkgs.nixlore.dev>
In-Reply-To: <64595.rc319723884@nixpkgs.nixlore.dev>
References: <64595@nixpkgs.nixlore.dev> <64595.rc319723884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64595#discussion_r319736684
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tacacs+/default.nix b/pkgs/servers/tacacs+/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  buildInputs = [ tcp_wrappers flex bison perl ];
> +
> +  meta = with stdenv.lib; {
> +    description = "TACACS+ authentication daemon";
> +    homepage = "http://www.shrubbery.net/tac_plus/";
> +    license = [ "cisco" ];

May I can link it to the Cisco license in https://github.com/facebook/tac_plus/blob/master/tacacs-F4.0.4.28/COPYING.
