From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R and OpenBLAS not buildable on MacOS X
Date: Thu, 05 Nov 2015 11:17:52 +0000
Message-ID: <10834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10834
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the error exposed in https://github.com/xianyi/OpenBLAS/issues/332 , OpenBLAS (and therefore R) cannot be installed.
However this error has been fixed before OpenBLAS v0.2.14 release (which is the one currently in NixPkgs).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10834
