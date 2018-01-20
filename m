From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: init at 6.0.0
Date: Sat, 20 Jan 2018 15:49:44 +0000
Message-ID: <34066.r90306908@nixpkgs.nixlore.dev>
In-Reply-To: <34066@nixpkgs.nixlore.dev>
References: <34066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34066#pullrequestreview-90306908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux
```
   File "/build/pypy-pypy-3f6eaa010fce/rpython/rlib/rvmprof/cintf.py", line 19, in <module>
    IS_SUPPORTED = detect_cpu.autodetect().startswith('x86')
   File "/build/pypy-pypy-3f6eaa010fce/rpython/jit/backend/detect_cpu.py", line 106, in autodetect
    return detect_model_from_host_platform()
   File "/build/pypy-pypy-3f6eaa010fce/rpython/jit/backend/detect_cpu.py", line 77, in detect_model_from_host_platform
    raise ProcessorAutodetectError("unknown machine name %s" % mach)
[translation:ERROR] ProcessorAutodetectError: unknown machine name aarch64
[translation] batch mode, not calling interactive helpers
builder for '/nix/store/c3mmc8c6yfmvwv9jh3w69yzn0w2460s7-pypy3-5.10.1.drv' failed with exit code 1
error: build of '/nix/store/c3mmc8c6yfmvwv9jh3w69yzn0w2460s7-pypy3-5.10.1.drv' failed
```
