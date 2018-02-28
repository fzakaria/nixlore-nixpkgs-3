From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worker: 3.8.5 -> 3.15.0
Date: Wed, 28 Feb 2018 19:07:03 +0000
Message-ID: <36092.c369347802@nixpkgs.nixlore.dev>
In-Reply-To: <36092@nixpkgs.nixlore.dev>
References: <36092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36092#issuecomment-369347802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36092&attempt_id=cf6fed36-c3be-47aa-97ac-f281492bab7c)

Partial log (click to expand)
```
g++ -DHAVE_CONFIG_H -I. -I../src/aguix   -pthread  -g -O2 -std=c++11 -Wall -c -o exprfilter_parser.o exprfilter_parser.cc
g++ -DHAVE_CONFIG_H -I. -I../src/aguix   -pthread  -g -O2 -std=c++11 -Wall -c -o exprfilter_scanner.o exprfilter_scanner.cc
g++ -DHAVE_CONFIG_H -I. -I../src/aguix   -pthread  -g -O2 -std=c++11 -Wall -c -o externalvdirop.o externalvdirop.cc
g++ -DHAVE_CONFIG_H -I. -I../src/aguix   -pthread  -g -O2 -std=c++11 -Wall -c -o fileentry.o fileentry.cc
g++ -DHAVE_CONFIG_H -I. -I../src/aguix   -pthread  -g -O2 -std=c++11 -Wall -c -o fileentry_color.o fileentry_color.cc
g++ -DHAVE_CONFIG_H -I. -I../src/aguix   -pthread  -g -O2 -std=c++11 -Wall -c -o fileentry_customcolor.o fileentry_customcolor.cc
g++ -DHAVE_CONFIG_H -I. -I../src/aguix   -pthread  -g -O2 -std=c++11 -Wall -c -o fileentry_typecheck.o fileentry_typecheck.cc
g++ -DHAVE_CONFIG_H -I. -I../src/aguix   -pthread  -g -O2 -std=c++11 -Wall -c -o filelock.o filelock.cc
building of '/nix/store/4m25aipc0803kqdiah4w95lc2h14avrn-worker-3.15.0.drv' timed out after 3200 seconds
[31;1merror:[0m build of '/nix/store/4m25aipc0803kqdiah4w95lc2h14avrn-worker-3.15.0.drv' failed
```
