From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maa-assistant-arknights: 5.24.2 -> 6.23.4
Date: Mon, 19 Oct 2026 03:20:12 +0000
Message-ID: <575756.rc4310049628@nixpkgs.nixlore.dev>
In-Reply-To: <575756.patch.6338476db427@nixpkgs.nixlore.dev>
References: <575756@nixpkgs.nixlore.dev> <575756.patch.6338476db427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756#discussion_r4310049628
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019032012.JPR9HGk_8LiJLhIqgFcu7PVvD4Y9TBJXn4YWgCudpZY@z>

> diff --git a/pkgs/by-name/ma/maa-assistant-arknights/pin.json b/pkgs/by-name/ma/maa-assistant-arknights/pin.json
> @@ -1,10 +1,18 @@
> [...]
> +    "version": "6.20.0",
> +    "hash": "sha256-zZH4c/tuFyK5UsSKkJxbRalYsnjzfYXPzau0FC6RDKk=",
> +    "maaUtils": {
> +      "rev": "6e9ba33f6ad835418097d9324c01c44a82825a2b",
> +      "hash": "sha256-g6FoqD3EBldHwgULILmxxR9rJajBP5fm6YJynUA8TFY="
> +    }
>    },
>    "beta": {

just remove the beta
