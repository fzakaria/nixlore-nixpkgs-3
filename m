From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentx: init at 2.2.0
Date: Mon, 26 Feb 2018 23:26:42 +0000
Message-ID: <32095.c368688278@nixpkgs.nixlore.dev>
In-Reply-To: <32095@nixpkgs.nixlore.dev>
References: <32095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32095#issuecomment-368688278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32095&attempt_id=544d3f75-0675-41c2-804a-1667989b2800)

Partial log (click to expand)
```
[ 41%] Built target opentx-x9d+-simulator
[ 41%] Linking CXX static library libshared.a
[ 41%] Built target shared
[ 41%] Linking CXX static library libsimulation.a
[ 41%] Built target simulation
[ 41%] Linking CXX static library libqcustomplot.a
[ 41%] Built target qcustomplot
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/6qiv8n9ggjiv0d79ymih3yhl0h6106li-opentx-2.2.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/6qiv8n9ggjiv0d79ymih3yhl0h6106li-opentx-2.2.1.drv' failed
```
