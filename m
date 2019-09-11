From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: getent, getconf fail to build with musl
Date: Wed, 11 Sep 2019 12:08:43 +0000
Message-ID: <68482.c530351401@nixpkgs.nixlore.dev>
In-Reply-To: <68482@nixpkgs.nixlore.dev>
References: <68482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68482#issuecomment-530351401
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using the `pkgsMusl` overlay seems to work for me...
```
$ nix-build -A pkgsMusl.getent
/nix/store/bx3cggx7r9dkj3d1dnj2arrd7af69sjf-getent-1003.1-2008
```
