From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spidermonkey fails to compile on ARMv7
Date: Mon, 09 Feb 2015 07:05:58 +0000
Message-ID: <6257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6257
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error while compiling spidermonkey on ARMv7 (with my recent fixes in staging this sorta works). Note that spidermonkey it is a dependency a default NixOS configuration, presumably used by polkit.

```
checking for valloc... yes
checking for __attribute__((always_inline))... yes
checking for __attribute__((malloc))... yes
checking for __attribute__((warn_unused_result))... yes
checking for __attribute__((noreturn))... yes
checking for LC_MESSAGES... yes
checking for localeconv... yes
checking for nspr-config... /nix/store/z1ac5xi858v8jr6gjap3jvgz72lkgqs1-nspr-4.10.8/bin/nspr-config
checking for NSPR - version >= 4.7.0... yes
checking for valid optimization flags... no
configure: error: These compiler flags are invalid: -Os -freorder-blocks -fomit-frame-pointer
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6257
