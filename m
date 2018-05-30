From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pony-stable: 0.1.1 -> 0.1.2
Date: Wed, 30 May 2018 09:37:32 +0000
Message-ID: <41235.c393097045@nixpkgs.nixlore.dev>
In-Reply-To: <41235@nixpkgs.nixlore.dev>
References: <41235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41235#issuecomment-393097045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41235&attempt_id=b51eed60-33d9-4b67-9809-814a100a6a9b)

Attempted: pony-stable

Partial log (click to expand)
```
/private/tmp/nix-build-pony-stable-0.1.2.drv-0/source/stable/main.pony:85:63: can't reference a method without calling it
          ["env"; "PONYPATH=" + ponypath] .> append(rest), env.exitcode)?
                                                              ^
Error:
/private/tmp/nix-build-pony-stable-0.1.2.drv-0/source/stable/main.pony:85:60: argument not a subtype of parameter
          ["env"; "PONYPATH=" + ponypath] .> append(rest), env.exitcode)?
                                                           ^
make: *** [Makefile:41: build/release/stable] Error 255
builder for '/nix/store/p942b1sp0gvzhw2crm5s4189a8fyshqr-pony-stable-0.1.2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/p942b1sp0gvzhw2crm5s4189a8fyshqr-pony-stable-0.1.2.drv' failed
```
