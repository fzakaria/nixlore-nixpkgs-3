From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu: init at 8.19.0.1
Date: Mon, 23 Jan 2017 19:56:50 +0000
Message-ID: <22040.c274598915@nixpkgs.nixlore.dev>
In-Reply-To: <22040@nixpkgs.nixlore.dev>
References: <22040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22040#issuecomment-274598915
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libpciaccess is broken on darwin so this doesn't evaluate. I tried to build it anyway but it failed with this.
```
common_interface.c:72:10: fatal error: 'sys/endian.h' file not found
#include <sys/endian.h>
```
