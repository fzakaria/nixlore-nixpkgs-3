From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xerox Phaser P3250 cups driver
Date: Mon, 20 Apr 2020 03:28:40 +0000
Message-ID: <80202.rc411069131@nixpkgs.nixlore.dev>
In-Reply-To: <80202.patch.7baa4186e3ae@nixpkgs.nixlore.dev>
References: <80202@nixpkgs.nixlore.dev> <80202.patch.7baa4186e3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80202#discussion_r411069131
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/xerox/xerox-phaser-p3250.nix b/pkgs/misc/cups/drivers/xerox/xerox-phaser-p3250.nix
> @@ -0,0 +1,87 @@
> [...]
> +    done;
> +    cp -r ./* $out/share/cups/model/xerox
> +    popd
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Xerox's Linux printing driver for Phaser P3250; includes binaries without source code";
> +    homepage = http://www.xerox.com/;

```suggestion
    homepage = "https://www.support.xerox.com/support/phaser-3250/file-download/enus.html?contentId=102275";
```
