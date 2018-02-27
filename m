From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkdocs: 0.16.3 -> 0.17.2
Date: Tue, 27 Feb 2018 16:31:55 +0000
Message-ID: <35860.c368939145@nixpkgs.nixlore.dev>
In-Reply-To: <35860@nixpkgs.nixlore.dev>
References: <35860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35860#issuecomment-368939145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35860&attempt_id=2552d0c1-f40d-4d1f-a640-91e8eea4df84)

Partial log (click to expand)
```
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/ywp9xx0658150smskjclsxfjvs2mmyxm-mkdocs-0.17.2...
wrapping `/nix/store/ywp9xx0658150smskjclsxfjvs2mmyxm-mkdocs-0.17.2/bin/mkdocs'...
running install tests
...................................................................................................................................................................................................................................
----------------------------------------------------------------------
Ran 227 tests in 4.652s

OK
/nix/store/ywp9xx0658150smskjclsxfjvs2mmyxm-mkdocs-0.17.2
```
