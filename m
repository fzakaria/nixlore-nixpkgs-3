From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-plus: 0.16.575.639 -> 1.2.235
Date: Wed, 28 Feb 2018 18:32:33 +0000
Message-ID: <35978.c369336825@nixpkgs.nixlore.dev>
In-Reply-To: <35978@nixpkgs.nixlore.dev>
References: <35978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35978#issuecomment-369336825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35978&attempt_id=2b82aea9-3abc-4744-9780-63390952b6e2)

Partial log (click to expand)
```
[  6%] Building CXX object iris/src/irisnet/CMakeFiles/irisnet.dir/moc_netnames.cpp.o
[  6%] Building CXX object iris/src/irisnet/CMakeFiles/irisnet.dir/moc_netavailability.cpp.o
[  6%] Building CXX object iris/src/irisnet/CMakeFiles/irisnet.dir/moc_netinterface.cpp.o
[  6%] Building CXX object iris/src/irisnet/CMakeFiles/irisnet.dir/moc_irisnetplugin.cpp.o
[  6%] Building CXX object iris/src/irisnet/CMakeFiles/irisnet.dir/corelib/netinterface_qtname.cpp.o
[  6%] Building CXX object iris/src/irisnet/CMakeFiles/irisnet.dir/corelib/netinterface_unix.cpp.o
[  6%] Building CXX object iris/src/irisnet/CMakeFiles/irisnet.dir/noncore/cutestuff/bsocket.cpp.o
[  6%] Building CXX object iris/src/irisnet/CMakeFiles/irisnet.dir/moc_addressresolver.cpp.o
building of '/nix/store/vwh95bxlp22awpp38mldvbdn2gs2z98q-psi-plus-1.2.235.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/vwh95bxlp22awpp38mldvbdn2gs2z98q-psi-plus-1.2.235.drv' failed
```
