From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] seadrive-gui: init at 1.0.7, seadrive-daemon: init at 1.0.7
Date: Tue, 13 Aug 2019 02:41:44 +0000
Message-ID: <66540.rc313201325@nixpkgs.nixlore.dev>
In-Reply-To: <66540.patch.a87ce2c2664a@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev> <66540.patch.a87ce2c2664a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540#discussion_r313201325
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  installPhase = ''
> +    mkdir --parent $out
> +    mv * $out/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://www.seafile.com/en/home/";
> +    description = "Enables you to access files on the Seafile server without syncing to local disk. It works like a network drive";

Bordering on `longDescription` here. Short and concise please.
