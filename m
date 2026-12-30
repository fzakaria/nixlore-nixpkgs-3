From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: enable strictDeps, add cmakeConfigModules and test, use tag
Date: Wed, 30 Dec 2026 09:33:55 +0000
Message-ID: <608021.c8216581404@nixpkgs.nixlore.dev>
In-Reply-To: <608021@nixpkgs.nixlore.dev>
References: <608021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608021#issuecomment-8216581404
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608021 --package gdal --package arrow-cpp.tests --package aws-sdk-cpp --package ceph --package arrow-glib --package zstd --package rerun --package python3Packages.pyarrow --package sumo --package turingdb --package utf8proc --package nanoarrow --package grpc --package arrow-cpp`
Commit: `6bc628b441794eedaff4e2570e8430478f93944d`

---
### `x86_64-linux`

  ✅ 2 tests built:

- arrow-cpp.tests.pkg-config
- arrow-cpp.tests.cmake-config

  ✅ 13 packages built:

- aws-sdk-cpp
- grpc
- arrow-cpp
- nanoarrow
- arrow-glib
- utf8proc
- zstd
- rerun
- python3Packages.pyarrow
- turingdb
- gdal
- sumo
- ceph

Built most of the direct revdeps...
