From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scotch: 7.0.12 -> 7.0.19, fix passthru.tests
Date: Fri, 01 Jan 2027 11:56:35 +0000
Message-ID: <609699.c8280443952@nixpkgs.nixlore.dev>
In-Reply-To: <609699@nixpkgs.nixlore.dev>
References: <609699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609699#issuecomment-8280443952
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream should not propagate zlib/bzip2/lzma for dynamicly linked scotch. I will patch SCOTCHConfig.cmake.
