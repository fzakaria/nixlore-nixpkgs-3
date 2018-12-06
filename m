From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-filetransfer: init at unstable-2018-10-22
Date: Thu, 06 Dec 2018 04:28:30 +0000
Message-ID: <51576.rc239324969@nixpkgs.nixlore.dev>
In-Reply-To: <51576.patch.670036d3a72b@nixpkgs.nixlore.dev>
References: <51576@nixpkgs.nixlore.dev> <51576.patch.670036d3a72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51576#discussion_r239324969
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/qr-filetransfer/default.nix b/pkgs/tools/networking/qr-filetransfer/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/claudiodangelis/qr-filetransfer;
> +    description = ''
> +      Transfer files over wifi from your computer to your mobile
> +      device by scanning a QR code without leaving the terminal
> +    '';
> +    longDescription = ''
> +    qr-filetransfer binds a web server to the address of your Wi-Fi network

This should be indented.
