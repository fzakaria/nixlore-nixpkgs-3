From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin3: 1.22.1 -> 1.22.2
Date: Fri, 13 Oct 2017 20:02:56 +0000
Message-ID: <30329.c336553713@nixpkgs.nixlore.dev>
In-Reply-To: <30329@nixpkgs.nixlore.dev>
References: <30329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30329#issuecomment-336553713
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested
```
nix-repl> :b pgadmin.override { postgresql = pkgs.postgresql100; }
```
and it builds, uses `postgresql100` libraries and does not have `-I/usr/include/postgresql`
