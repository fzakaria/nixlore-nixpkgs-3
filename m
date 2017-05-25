From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Janestreet 0.9
Date: Thu, 25 May 2017 13:37:48 +0000
Message-ID: <25658.c304011933@nixpkgs.nixlore.dev>
In-Reply-To: <25658@nixpkgs.nixlore.dev>
References: <25658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25658#issuecomment-304011933
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`re2` does not build on darwin:

```
/nix/store/d0vj5xfr85716dz2k8xb6fhygxgllk3b-bash-4.4-p12/bin/bash: g++: command not found
make[1]: *** [Makefile:161: obj/util/arena.o] Error 127
```
