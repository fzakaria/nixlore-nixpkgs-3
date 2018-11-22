From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 16:19:56 +0000
Message-ID: <50835.c441076357@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441076357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=0aad0946-f313-459d-9870-1e333797faf4)

Attempted: go_1_11

Partial log (click to expand)
```
banner         print installation banner
bootstrap      rebuild everything
clean          deletes all built files
env [-p]       print environment (-p: include $PATH)
install [dir]  install individual directory
version        print Go version

All commands take -v flags to emit extra information.
builder for '/nix/store/nqha7v52qqny7miagbhzl45frv8g02s3-go-1.11.2.drv' failed with exit code 1
error: build of '/nix/store/nqha7v52qqny7miagbhzl45frv8g02s3-go-1.11.2.drv' failed
```
