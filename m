From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crc-reveng: init at 2.1.0
Date: Sat, 15 Feb 2020 20:30:08 +0000
Message-ID: <80199.rc379854277@nixpkgs.nixlore.dev>
In-Reply-To: <80199.patch.836fd8371612@nixpkgs.nixlore.dev>
References: <80199@nixpkgs.nixlore.dev> <80199.patch.836fd8371612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80199#discussion_r379854277
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/crc-reveng/default.nix b/pkgs/tools/security/crc-reveng/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Arbitrary-precision CRC calculator and algorithm finder";
> +    homepage = "http://reveng.sourceforge.net/";
> +    maintainers = with maintainers; [ btlvr ];
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.x86_64;
```
