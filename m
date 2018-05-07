From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Mon, 07 May 2018 09:00:46 +0000
Message-ID: <39482.c387003752@nixpkgs.nixlore.dev>
In-Reply-To: <39482@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#issuecomment-387003752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39482&attempt_id=17d22b51-f7aa-48dc-ac5b-0ee8b74bd1ce)

Attempted: meguca

Partial log (click to expand)
```
fatal: unable to access 'https://github.com/jteeuwen/go-bindata/': Could not resolve host: github.com
package github.com/jteeuwen/go-bindata/...: exit status 128
github.com/mailru/easyjson (download)
# cd .; git clone https://github.com/mailru/easyjson /build/meguca-4c23a96/.home/go/src/github.com/mailru/easyjson
Cloning into '/build/meguca-4c23a96/.home/go/src/github.com/mailru/easyjson'...
fatal: unable to access 'https://github.com/mailru/easyjson/': Could not resolve host: github.com
package github.com/mailru/easyjson/...: exit status 128
make: *** [Makefile:62: generate] Error 1
builder for '/nix/store/jx95dk28nfd9y3fxbixfdmir2r3xkykj-meguca-unstable-2018-05-05.drv' failed with exit code 2
error: build of '/nix/store/jx95dk28nfd9y3fxbixfdmir2r3xkykj-meguca-unstable-2018-05-05.drv' failed
```
