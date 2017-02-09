From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libidn2 does not build on Darwin
Date: Thu, 09 Feb 2017 18:53:26 +0000
Message-ID: <22595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22595
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wget` now depends on `libidn2`, but it fails on Darwin at present (10.12.3) with:

```
idn2.c:34:10: fatal error: 'error.h' file not found
#include "error.h"
         ^
1 error generated.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22595
