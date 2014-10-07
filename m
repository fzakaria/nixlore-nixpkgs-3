From: "Eternity-Yarr" <Eternity-Yarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-3.4 fails on NixOps deployed Hetzner machine
Date: Tue, 07 Oct 2014 06:03:52 +0000
Message-ID: <1830.c58141020@nixpkgs.nixlore.dev>
In-Reply-To: <1830@nixpkgs.nixlore.dev>
References: <1830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1830#issuecomment-58141020
X-GitHub-Login: Eternity-Yarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cat hello.c 
#include <stdio.h>

    int main() {
        printf("Hello World");
        return 0;
    }
```
