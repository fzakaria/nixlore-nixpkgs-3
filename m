From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flex does not build on Darwin
Date: Mon, 14 Apr 2014 01:13:06 +0000
Message-ID: <2246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2246
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Undefined symbols for architecture x86_64:
  "_yylex", referenced from:
      _main in libmain.o
ld: symbol(s) not found for architecture x86_64
collect2: error: ld returned 1 exit status
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2246
