From: "petrkr" <petrkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Trezor luks
Date: Sun, 10 Mar 2019 19:02:26 +0000
Message-ID: <56551.rc264053324@nixpkgs.nixlore.dev>
In-Reply-To: <56551.rc263829054@nixpkgs.nixlore.dev>
References: <56551@nixpkgs.nixlore.dev> <56551.rc263829054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56551#discussion_r264053324
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trezor-cipher-key-value/default.nix b/pkgs/tools/misc/trezor-cipher-key-value/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    description = "Pipeline utlility to encrypt/decrypt values using TREZOR device";
> +    homepage = https://www.github.com/xaionaro-go/trezorCipherKeyValue;
> +    #license = licenses.lgpl3;

Original author does not provided license info and I used some other package's .nix file to edit, so commented out, because do not know what to use, feel free to delete it. As wrote before it's working proof-of-concept, contribution is welcome.
