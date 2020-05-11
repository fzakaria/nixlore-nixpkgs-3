From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yed: 3.19.1.1 -> 3.20
Date: Mon, 11 May 2020 15:21:21 +0000
Message-ID: <87573.c626771331@nixpkgs.nixlore.dev>
In-Reply-To: <87573@nixpkgs.nixlore.dev>
References: <87573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87573#issuecomment-626771331
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me.

@r-ryantm for unfree packages it might help to prefix the build instruction with `NIXPKGS_ALLOW_UNFREE=1 `, so in the report above it would become 
```
nix-build -A yed https://github.com/r-ryantm/nixpkgs/archive/0e0995d14cca692cd1ddd11fb4a725f7f82eee04.tar.gz
```
