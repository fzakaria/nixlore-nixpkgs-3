From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: 3.2.8 -> 3.2.9
Date: Wed, 18 Jul 2018 11:47:56 +0000
Message-ID: <43690.c405903486@nixpkgs.nixlore.dev>
In-Reply-To: <43690@nixpkgs.nixlore.dev>
References: <43690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43690#issuecomment-405903486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43690&attempt_id=9137f41b-dbba-4c68-a752-25f8033ab03d)

Attempted: osquery

Partial log (click to expand)
```
[ 88%] Built target shell
Scanning dependencies of target osquery_benchmarks
[ 88%] Building CXX object osquery/CMakeFiles/osquery_benchmarks.dir/main/benchmarks.cpp.o
<command-line>:0:15: warning: ISO C++11 requires whitespace after the macro name
[ 88%] Building CXX object osquery/CMakeFiles/osquery_benchmarks.dir/database/benchmarks/database_benchmarks.cpp.o
<command-line>:0:15: warning: ISO C++11 requires whitespace after the macro name
[ 89%] Building CXX object osquery/CMakeFiles/osquery_benchmarks.dir/events/benchmarks/events_benchmarks.cpp.o
<command-line>:0:15: warning: ISO C++11 requires whitespace after the macro name
building of '/nix/store/k9vlyc66arfnlyi67d1sfzv02ba1hjc4-osquery-3.2.9.drv' timed out after 3600 seconds
error: build of '/nix/store/k9vlyc66arfnlyi67d1sfzv02ba1hjc4-osquery-3.2.9.drv' failed
```
