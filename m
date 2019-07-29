From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsctl: init at 0.15.4
Date: Mon, 29 Jul 2019 06:27:32 +0000
Message-ID: <63960.rc308071091@nixpkgs.nixlore.dev>
In-Reply-To: <63960.patch.4032ca6bf098@nixpkgs.nixlore.dev>
References: <63960@nixpkgs.nixlore.dev> <63960.patch.4032ca6bf098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63960#discussion_r308071091
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gsctl/default.nix b/pkgs/applications/misc/gsctl/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "The Giant Swarm command line interface";
> +    homepage = https://github.com/giantswarm/gsctl;
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ joesalisbury ];
> +    platforms = stdenv.lib.platforms.all;

```suggestion
    platforms = platforms.all;
```
