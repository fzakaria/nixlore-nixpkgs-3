From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: support macOS
Date: Tue, 12 Mar 2019 07:08:42 +0000
Message-ID: <56740.c471882533@nixpkgs.nixlore.dev>
In-Reply-To: <56740@nixpkgs.nixlore.dev>
References: <56740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56740#issuecomment-471882533
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason this doesn't build on darwin. Complains about a missing header:
```
/tmp/nix-build-kitty-0.13.3.drv-0/source/kitty/logging.c:14:10: fatal error: 'os/log.h' file not found
#include <os/log.h>
```
