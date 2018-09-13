From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Thu, 13 Sep 2018 02:16:25 +0000
Message-ID: <45644.c420860234@nixpkgs.nixlore.dev>
In-Reply-To: <45644@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#issuecomment-420860234
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git cherry-pick -x c44504410ba5a3bd76a99e7907533779c2b17694^..8d4afa5f2ef0fbdf042069ac71479bba1
104bbc8
```

[release-18.09 735b1e10b48] pythonPackages.eth-hash: init at 0.1.14
 Date: Sun Aug 26 14:09:30 2018 +0300
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/eth-hash/default.nix
[release-18.09 923a6b22e6d] pythonPackages.eth-typing: init at 1.1.0
 Date: Sun Aug 26 14:11:02 2018 +0300
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/eth-typing/default.nix
[release-18.09 d72f81ed5a7] pythonPackages.eth-utils: init at 1.2.0
 Date: Sun Aug 26 14:12:06 2018 +0300
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/eth-utils/default.nix
[release-18.09 832dcfdb11a] pythonPackages.rlp: fix build
 Date: Sun Aug 26 14:13:24 2018 +0300
 1 file changed, 13 insertions(+), 3 deletions(-)
[release-18.09 f8c8a233897] pythonPackages.python-u2flib-host: init at 3.0.3
 Date: Sun Aug 26 15:15:27 2018 +0300
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-u2flib-host/default.nix
[release-18.09 ff6e4d0369c] pythonPackages.ledgerblue: fix build inputs
 Date: Sun Aug 26 15:16:08 2018 +0300
 1 file changed, 7 insertions(+), 2 deletions(-)
[release-18.09 825f91bdcc1] pythonPackage.pymsgbox: init at 1.0.6
 Date: Sun Aug 26 15:43:42 2018 +0300
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymsgbox/default.nix
[release-18.09 91f488c3bf8] pythonPackage.backports-shutil-which: init at 3.5.1
 Date: Sun Aug 26 15:44:16 2018 +0300
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/backports-shutil-which/default.nix
[release-18.09 ed0fc7dc1db] pythonPackages.libagent: fix propagatedBuildInputs
 Date: Sun Aug 26 15:44:38 2018 +0300
 1 file changed, 5 insertions(+), 9 deletions(-)
[release-18.09 29f4541a82d] pythonPackage.backports-shutil-which: enable tests
 Date: Mon Aug 27 10:35:54 2018 +0100
 1 file changed, 6 insertions(+), 3 deletions(-)


Pushed for ZHF #45960
