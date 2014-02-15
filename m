From: "PkmX" <PkmX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable NaCl support on chromium
Date: Sat, 15 Feb 2014 14:13:38 +0000
Message-ID: <1748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1748
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `enableNaCl = true` to chromium currently fails to build with the following error:

```
ninja: Entering directory `out/Release'
ninja: error: '../../native_client/toolchain/.tars/naclsdk_linux_x86.tgz', needed by 'gen/sdk/toolchain/linux_x86_newlib/stamp.untar', missing and no known rule to make it
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1748
