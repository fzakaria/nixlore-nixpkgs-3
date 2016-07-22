From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql: fix replication tests
Date: Fri, 22 Jul 2016 16:22:28 +0000
Message-ID: <17174.c234589309@nixpkgs.nixlore.dev>
In-Reply-To: <17174@nixpkgs.nixlore.dev>
References: <17174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17174#issuecomment-234589309
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @grahamc! Here is what I did:
$ nix-build nixos/tests/mysql-replication.nix
$ nix-build nixos/tests/mysql.nix
