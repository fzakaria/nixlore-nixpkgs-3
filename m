From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 0.0.20190123 -> 0.0.20190406 [backport 19.03]
Date: Wed, 17 Apr 2019 07:53:14 +0000
Message-ID: <59762.c483977854@nixpkgs.nixlore.dev>
In-Reply-To: <59762@nixpkgs.nixlore.dev>
References: <59762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59762#issuecomment-483977854
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not merge yet. Breaks on all kernels:
```
mnlg.c:16:10: fatal error: libmnl/libmnl.h: No such file or directory
 #include <libmnl/libmnl.h>
          ^~~~~~~~~~~~~~~~~
```
