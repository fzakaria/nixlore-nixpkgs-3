From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sun, 29 Nov 2026 02:08:05 +0000
Message-ID: <594575.c7249231230@nixpkgs.nixlore.dev>
In-Reply-To: <594575@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#issuecomment-7249231230
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129020805.aJarIHVzAlmiv4vYFr-BFp7kYiudLcntTd_pvCkdAvk@z>

We should probably also set `-Dpack-relative-relocs=true`: systemd only disables it by default for glibc < 2.36 compatibility ([commit](https://github.com/systemd/systemd/commit/aee67454d205ca24984282518a7ce68b8db085e9))
