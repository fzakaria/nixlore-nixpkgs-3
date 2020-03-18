From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 6.4.6 -> 6.6.4
Date: Wed, 18 Mar 2020 07:53:29 +0000
Message-ID: <82690.c600474926@nixpkgs.nixlore.dev>
In-Reply-To: <82690@nixpkgs.nixlore.dev>
References: <82690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82690#issuecomment-600474926
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if these dependencies (`zstd`, `snappy`,...) should not move to `propagatedBuildInputs`?
