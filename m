From: "ragnard" <ragnard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] azul-zulu: New package
Date: Thu, 28 May 2015 15:03:56 +0000
Message-ID: <8041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8041
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds support for the Azul Zulu JVM [1](http://www.azulsystems.com/products/zulu). Azul Zulu is a certified build of OpenJDK, providing binaries for Linux, Windows and OSX. It's appealing as it is a solid build of OpenJDK available for download without the hurdles of Oracle JDK.

I've tested this on some of my work JVM code (clojure) and I've also been able to run IntelliJ.

I'd like to get some more eyes on this and would appreciate people testing it with various Java apps. Also, we should be able to support OSX/Windows binaries are provided, but I don't have easy access to those environments.

Ping @shlevy @edolstra as you're maintainers of OpenJDK and can probably provide more insight around JVM/openjdk oddities that I might've missed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8041
base-commit: 53ff1909cde8e757b566a693fe65b352654692dd
