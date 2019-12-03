From: "lambdafu" <lambdafu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: John the Ripper binaries require AVX512BW extensions
Date: Tue, 03 Dec 2019 15:01:26 +0000
Message-ID: <74918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74918
X-GitHub-Login: lambdafu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I installed john the ripper from the binary cache, and executing it fails with:

```
$ john
Sorry, AVX512BW is required for this build
```

I have a recent laptop (Thinkpad T480s) with i7-8550U CPUs, but apparently that's not good enough.

It would be good to compile john with less demanding requirements for the benefit of most users, and maybe output a message how to compile it yourself on nix systems.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74918
