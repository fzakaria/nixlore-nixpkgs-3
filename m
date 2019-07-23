From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Tue, 23 Jul 2019 10:06:20 +0000
Message-ID: <61438.rc306235923@nixpkgs.nixlore.dev>
In-Reply-To: <61438.rc304324168@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.rc304324168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r306235923
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsystemtap/default.nix b/pkgs/development/libraries/libsystemtap/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/include
> +    cp -r includes/* $out/include/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "systemtap-sdt-dev - statically defined probes development files";

Thanks, improved :)
