From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Sat, 28 Apr 2018 11:04:38 +0000
Message-ID: <39482.c385166488@nixpkgs.nixlore.dev>
In-Reply-To: <39482@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#issuecomment-385166488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39482&attempt_id=a5278e8d-0c49-4b44-a798-e0be4ca2a54b)

Attempted: meguca

Partial log (click to expand)
```
fatal: unable to access 'https://github.com/jteeuwen/go-bindata/': Could not resolve host: github.com
package github.com/jteeuwen/go-bindata/...: exit status 128
github.com/mailru/easyjson (download)
# cd .; git clone https://github.com/mailru/easyjson /build/meguca-4961e76/.home/go/src/github.com/mailru/easyjson
Cloning into '/build/meguca-4961e76/.home/go/src/github.com/mailru/easyjson'...
fatal: unable to access 'https://github.com/mailru/easyjson/': Could not resolve host: github.com
package github.com/mailru/easyjson/...: exit status 128
make: *** [Makefile:61: generate] Error 1
builder for '/nix/store/9yb0qwrknqx4ry1sqm9clplwbnwbdip2-meguca-unstable-2018-04-25.drv' failed with exit code 2
error: build of '/nix/store/9yb0qwrknqx4ry1sqm9clplwbnwbdip2-meguca-unstable-2018-04-25.drv' failed
```
