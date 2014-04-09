From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub2 does not build
Date: Wed, 09 Apr 2014 17:41:59 +0000
Message-ID: <2192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2192
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building util/grub_script_check-grub-script-check.o
grub_script.yy.c:2354:13: error: 'yy_fatal_error' defined but not used [-Werror=unused-function]
 static void yy_fatal_error (yyconst char* msg , yyscan_t yyscanner)
```

Not sure where that's coming from. My nixpkgs is at d54a8052812d7ab93a18f667edc15bcda4640bae

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2192
