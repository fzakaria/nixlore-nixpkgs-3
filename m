From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pony-stable: 0.1.1 -> 0.1.2
Date: Wed, 30 May 2018 09:20:44 +0000
Message-ID: <41235.c393091739@nixpkgs.nixlore.dev>
In-Reply-To: <41235@nixpkgs.nixlore.dev>
References: <41235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41235#issuecomment-393091739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41235&attempt_id=cc1c7a45-370d-4919-a4db-41b014d9892b)

Attempted: pony-stable

Partial log (click to expand)
```
/build/source/stable/main.pony:85:63: can't reference a method without calling it
          ["env"; "PONYPATH=" + ponypath] .> append(rest), env.exitcode)?
                                                              ^
Error:
/build/source/stable/main.pony:85:60: argument not a subtype of parameter
          ["env"; "PONYPATH=" + ponypath] .> append(rest), env.exitcode)?
                                                           ^
make: *** [Makefile:41: build/release/stable] Error 255
builder for '/nix/store/k47cksmn41yipn9vsp8g53cmavzr8igs-pony-stable-0.1.2.drv' failed with exit code 2
error: build of '/nix/store/k47cksmn41yipn9vsp8g53cmavzr8igs-pony-stable-0.1.2.drv' failed
```
