From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: init at 3.4
Date: Tue, 24 Jul 2018 14:37:49 +0000
Message-ID: <44017.rc204782517@nixpkgs.nixlore.dev>
In-Reply-To: <44017.patch.72014f0f9646@nixpkgs.nixlore.dev>
References: <44017@nixpkgs.nixlore.dev> <44017.patch.72014f0f9646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44017#discussion_r204782517
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/android-file-transfer/default.nix b/pkgs/tools/filesystems/android-file-transfer/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  installPhase = ''
> +    make install
> +  '';
> +  meta = with stdenv.lib; {
> +    description = "Reliable MTP client with minimalistic UI";
> +    longDescription = ''
> +    '';
> +    homepage = "http://whoozle.github.io/android-file-transfer-linux/";

Quotes are not necessary around URLs.
