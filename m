From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srelay: 0.4.8b6 -> 0.4.8
Date: Wed, 28 Feb 2018 17:35:13 +0000
Message-ID: <36033.c369318352@nixpkgs.nixlore.dev>
In-Reply-To: <36033@nixpkgs.nixlore.dev>
References: <36033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36033#issuecomment-369318352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36033&attempt_id=1ec0b743-9764-49a2-80e7-7d4049ab06ab)

Partial log (click to expand)
```
     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
main.c:741:5: warning: ignoring return value of 'setregid', declared with attribute warn_unused_result [-Wunused-result]
     setregid(-1, PROCGID);
     ^~~~~~~~~~~~~~~~~~~~~
main.c:742:5: warning: ignoring return value of 'setreuid', declared with attribute warn_unused_result [-Wunused-result]
     setreuid(-1, PROCUID);
     ^~~~~~~~~~~~~~~~~~~~~
make: *** [Makefile:25: main.o] Error 1
builder for '/nix/store/41xhk5867mr4mz33nc17ak8im2y7h872-srelay-0.4.8.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/41xhk5867mr4mz33nc17ak8im2y7h872-srelay-0.4.8.drv' failed
```
