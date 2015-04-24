From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Fri, 24 Apr 2015 15:39:39 +0000
Message-ID: <7357.c95970121@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-95970121
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But now NM doesn't compile:

```
make[4]: Entering directory '/tmp/nix-build-network-manager-1.0.0.drv-0/NetworkManager-1.0.0/li
bnm-core/tests'
  CC       test-compare.o
  CCLD     test-compare
/nix/store/sfb03nqk9gh67sika5l1f1ivvch0vklq-binutils-2.23.1/bin/ld: cannot find -lcrypto
/nix/store/sfb03nqk9gh67sika5l1f1ivvch0vklq-binutils-2.23.1/bin/ld: cannot find -lssl
```
