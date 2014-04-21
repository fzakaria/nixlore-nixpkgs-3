From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: icu4c build broken on Darwin
Date: Mon, 21 Apr 2014 13:57:09 +0000
Message-ID: <2341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2341
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very recent breakage, but the build fails with:

```
error: /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/install_name_tool: changing install names or rpaths can't be redone for: /nix/store/7jq7bkf6q9qy2sxqhksbnjq15zy48vlq-icu4c-52.1/lib/libiculx.52.1.dylib (for architecture x86_64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2341
