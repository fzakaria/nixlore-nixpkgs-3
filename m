From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nicotineplus: init at 1.4.1
Date: Sun, 13 Jan 2019 08:44:32 +0000
Message-ID: <53861.rc247338327@nixpkgs.nixlore.dev>
In-Reply-To: <53861.patch.080824e46580@nixpkgs.nixlore.dev>
References: <53861@nixpkgs.nixlore.dev> <53861.patch.080824e46580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53861#discussion_r247338327
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/nicotine-plus/default.nix b/pkgs/applications/networking/p2p/nicotine-plus/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Python Soulseek Client";
> +    homepage = http://www.nicotine-plus.org/;
> +    downloadPage = https://github.com/Nicotine-Plus/nicotine-plus/releases;
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ "6AA4FD" ];
> +    longDescription = ''
> +    Nicotine+ is an updated fork of the popular Nicotine client for Soulseek,

```suggestion
      Nicotine+ is an updated fork of the popular Nicotine client for Soulseek,
```
