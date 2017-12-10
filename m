From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: moonscript
Date: Sun, 10 Dec 2017 10:07:26 +0000
Message-ID: <32530.c350537517@nixpkgs.nixlore.dev>
In-Reply-To: <32530@nixpkgs.nixlore.dev>
References: <32530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32530#issuecomment-350537517
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> edanaher@kroen:~/nixpkgs$ nix-shell -p nix-info --run nix-info -m
> error: undefined variable ‘nix-info’ at (string):1:66
> ```

`nix-info -m` should be in double quotes, otherwise shell interprets it as multiple arguments. Not that it is needed in a package request anyway :-)
