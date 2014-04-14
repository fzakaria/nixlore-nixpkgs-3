From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gsasl fails to build on Darwin
Date: Mon, 14 Apr 2014 18:44:10 +0000
Message-ID: <2259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2259
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  CCLD   libshishi.la
warning: /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/nm: no name list
warning: /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/nm: no name list
warning: /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/nm: no name list
warning: /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/nm: no name list
warning: /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/nm: no name list
Undefined symbols for architecture x86_64:
  "_res_9_dn_expand", referenced from:
      _shishi_resolv in resolv.o
  "_res_9_query", referenced from:
      _shishi_resolv in resolv.o
ld: symbol(s) not found for architecture x86_64
collect2: error: ld returned 1 exit status
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2259
