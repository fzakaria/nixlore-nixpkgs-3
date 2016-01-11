From: "lfam" <lfam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upcoming security update for Go 1.5
Date: Mon, 11 Jan 2016 07:38:03 +0000
Message-ID: <12318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12318
X-GitHub-Login: lfam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The golang people have announced they will be issuing Go 1.5.3 on Wednesday
January 13 [0] in order to fix a bug in the math/big library. They request that
all programs compiled with vulnerable versions of the library be recompiled [1]:

> We will also announce and request that all Go programs using the math/big
> package that were compiled with version 1.5, 1.5.1, or 1.5.2 be recompiled
> with  1.5.3 (when released) due to the static linking nature of the Go
> toolchain.

[0]
https://groups.google.com/forum/#!topic/golang-nuts/lXeB-v400ZM

[1]
http://www.openwall.com/lists/oss-security/2015/12/21/6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12318
