From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: Remove gflags dependency
Date: Sat, 20 Jul 2019 00:14:39 +0000
Message-ID: <64987.c513416837@nixpkgs.nixlore.dev>
In-Reply-To: <64987@nixpkgs.nixlore.dev>
References: <64987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64987#issuecomment-513416837
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rocksdb` itself builds fine for me on macos 10.13, reverse dependency `blockbook` seems to need a `ulimit` tweak (which I'll submit separately) to build successfully on macos.
