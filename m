From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: 0.6.0 -> 0.6.2
Date: Tue, 16 Jan 2018 19:25:02 +0000
Message-ID: <33945.r89218386@nixpkgs.nixlore.dev>
In-Reply-To: <33945@nixpkgs.nixlore.dev>
References: <33945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33945#pullrequestreview-89218386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: cache.julialang.org
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: api.github.com
make[1]: *** [/tmp/nix-build-julia-0.6.2.drv-0/source/deps/libuv.mk:4: /tmp/nix-build-julia-0.6.2.drv-0/source/deps/srccache/libuv-d8ab1c6a33e77bf155facb54215dd8798e13825d.tar.gz] Error 6
make: *** [Makefile:85: julia-deps] Error 2
builder for ‘/nix/store/9v81p6j7zaqw1m3ira4f3q7bxmvwwb0z-julia-0.6.2.drv’ failed with exit code 2
error: build of ‘/nix/store/9v81p6j7zaqw1m3ira4f3q7bxmvwwb0z-julia-0.6.2.drv’ failed
```
