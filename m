From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 2.1.1 -> 3.1.0
Date: Fri, 23 Aug 2019 23:23:43 +0000
Message-ID: <67276.c524491127@nixpkgs.nixlore.dev>
In-Reply-To: <67276@nixpkgs.nixlore.dev>
References: <67276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67276#issuecomment-524491127
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on ``darwin`` with.

```In file included from smartcard/scard/winscarddll.c:26:
smartcard/scard/winscarddll.h:280:13: error: unknown type name 'LPTSTR'
    OUT     LPTSTR mszReaders,
            ^
smartcard/scard/winscarddll.h:286:13: error: unknown type name 'LPTSTR'
    OUT     LPTSTR mszGroups,
            ^
smartcard/scard/winscarddll.h:304:9: error: unknown type name 'LPTSTR'
    OUT LPTSTR szReaderName,
        ^
smartcard/scard/winscarddll.c:529:13: error: unknown type name 'LPTSTR'
    OUT     LPTSTR mszReaders,
            ^
smartcard/scard/winscarddll.c:543:13: error: unknown type name 'LPTSTR'
    OUT     LPTSTR mszGroups,
            ^
smartcard/scard/winscarddll.c:582:9: error: unknown type name 'LPTSTR'
    OUT LPTSTR szReaderName,
        ^
6 errors generated.
error: command 'clang' failed with exit status 1```
