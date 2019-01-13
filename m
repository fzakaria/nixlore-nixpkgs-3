From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nicotineplus: init at 1.4.1
Date: Sun, 13 Jan 2019 04:21:46 +0000
Message-ID: <53861.rc247333629@nixpkgs.nixlore.dev>
In-Reply-To: <53861.patch.da9ab66e0a29@nixpkgs.nixlore.dev>
References: <53861@nixpkgs.nixlore.dev> <53861.patch.da9ab66e0a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53861#discussion_r247333629
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/nicotineplus/default.nix b/pkgs/applications/networking/p2p/nicotineplus/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Python Soulseek Client";
> +    homepage = http://www.nicotine-plus.org/;
> +    downloadPage = https://github.com/Nicotine-Plus/nicotine-plus/releases;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ "6AA4FD" ];
> +    platforms = platforms.all;

```suggestion
```

`buildPythonApplication` should set platforms appropriately.
