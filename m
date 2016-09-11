From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: add support for x86_64-darwin
Date: Sun, 11 Sep 2016 12:39:48 +0000
Message-ID: <17861.c246178174@nixpkgs.nixlore.dev>
In-Reply-To: <17861@nixpkgs.nixlore.dev>
References: <17861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17861#issuecomment-246178174
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is broken by this PR on Linux.

```
-- Looking for X11
CMake Error at /nix/store/v13q9wmqxg77hd7f1kljhbq5qcr87gxb-cmake-3.6.0/share/cmake-3.6/Modules/FindX11.cmake:439 (message):
  Could not find X11
Call Stack (most recent call first):
  cmake/modules/SearchInstalledSoftware.cmake:137 (find_package)
  CMakeLists.txt:58 (include)
```
