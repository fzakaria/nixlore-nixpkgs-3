From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kallisto: 0.43.1 -> 0.46.0
Date: Fri, 05 Jul 2019 20:03:07 +0000
Message-ID: <64289.c508851268@nixpkgs.nixlore.dev>
In-Reply-To: <64289@nixpkgs.nixlore.dev>
References: <64289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64289#issuecomment-508851268
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails for me locally.

```
builder for '/nix/store/67w9r2sfyy0pr8gvys0nxwmlp3bfs93d-kallisto-0.46.0.drv' failed with exit code 2; last 10 log lines:
  Scanning dependencies of target kallisto
  make[2]: *** No rule to make target '../src/../ext/htslib/libhts.a', needed by 'src/kallisto'.  Stop.
  make[2]: *** Waiting for unfinished jobs....
  [ 89%] Building CXX object src/CMakeFiles/kallisto.dir/main.cpp.o
  make[1]: *** [CMakeFiles/Makefile2:130: src/CMakeFiles/kallisto.dir/all] Error 2
  make[1]: *** Waiting for unfinished jobs....
  [ 93%] No install step for 'htslib'
  [ 96%] Completed 'htslib'
  [ 96%] Built target htslib
  make: *** [Makefile:130: all] Error 2
```

@GrahamcOfBorg build
