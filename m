From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stacer: init at 1.1.0
Date: Thu, 16 Jan 2020 18:53:11 +0000
Message-ID: <77808.rc367590566@nixpkgs.nixlore.dev>
In-Reply-To: <77808.patch.8d3e9223ea1f@nixpkgs.nixlore.dev>
References: <77808@nixpkgs.nixlore.dev> <77808.patch.8d3e9223ea1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77808#discussion_r367590566
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/stacer/default.nix b/pkgs/tools/admin/stacer/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    description = "Linux System Optimizer and Monitoring";
> +    homepage = "https://github.com/oguzhaninan/Stacer";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ jonringer ];
> +  };
> +}
> +

```suggestion
```
