From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Outdated JRE
Date: Mon, 30 Nov 2015 01:58:26 +0000
Message-ID: <11353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11353
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
***
Unfortunately, we may not download file jdk-6u45-linux-x64.bin automatically.
Please, go to http://www.oracle.com/technetwork/java/javase/downloads/jdk6downloads-1902814.html, download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 jdk-6u45-linux-x64.bin
or
  nix-prefetch-url --type sha256 file://path/to/jdk-6u45-linux-x64.bin

***
```

But latest JDK is _JDK 8u66_ http://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-2133151.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11353
