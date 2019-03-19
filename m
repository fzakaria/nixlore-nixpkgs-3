From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: init at 4.4.0.r1
Date: Tue, 19 Mar 2019 04:02:22 +0000
Message-ID: <57859.rc266724655@nixpkgs.nixlore.dev>
In-Reply-To: <57859.patch.a9a03c707388@nixpkgs.nixlore.dev>
References: <57859@nixpkgs.nixlore.dev> <57859.patch.a9a03c707388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57859#discussion_r266724655
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    pyinotify
> +    pysqlite
> +    python-Levenshtein
> +    pyxdg
> +    websocket_client
> +  ];
> +
> +  doCheck = false;

Why were these disabled? I think you were only missing `pytest` and possibly there's an extension.
