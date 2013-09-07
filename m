From: "danieroux" <danieroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Coreutils/gettext on darwin take 2
Date: Sat, 07 Sep 2013 14:46:12 +0000
Message-ID: <939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/939
X-GitHub-Login: danieroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/902

After that PR, I've upgraded the OS compiler.

I've now done the following:
- Uninstalled the 4.1 devtools with `sudo /Library/Developer/4.1/uninstall-devtools --mode=all`
- Installed the official Command Line Tools for Xcode for Lion from http://developer.apple.com/downloads

So the OS compiler is now:

```
$ gcc --version
i686-apple-darwin11-llvm-gcc-4.2 (GCC) 4.2.1 (Based on Apple Inc. build 5658) (LLVM build 2336.11.00)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/939
base-commit: af96f91a1283a31b8185b50731169f085a6cb467
