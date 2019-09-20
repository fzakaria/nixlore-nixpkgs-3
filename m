From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: 10.3.17 -> 10.3.18
Date: Fri, 20 Sep 2019 10:26:12 +0000
Message-ID: <68541.c533499135@nixpkgs.nixlore.dev>
In-Reply-To: <68541@nixpkgs.nixlore.dev>
References: <68541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68541#issuecomment-533499135
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to Hydra, merging this PR broke build on darwin with:
```
CMake Error at cmake/plugin.cmake:284 (MESSAGE):
  Plugin AUTH_PAM cannot be built
Call Stack (most recent call first):
  CMakeLists.txt:416 (CONFIGURE_PLUGINS)
```
Issue: https://github.com/NixOS/nixpkgs/issues/69034
