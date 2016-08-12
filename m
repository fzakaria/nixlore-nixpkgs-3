From: "dbrock" <dbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Parity (Ethereum client)
Date: Fri, 12 Aug 2016 09:24:06 +0000
Message-ID: <17670.c239401190@nixpkgs.nixlore.dev>
In-Reply-To: <17670@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670#issuecomment-239401190
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, okay, that explains a lot, thanks. Might have to wait for the next official release of Parity then. (I'm guessing it's going to the network because it's a development version...) The current version (1.2.4) unfortunately seems to depend on a broken (https://github.com/facebook/rocksdb/issues/1117) RocksDB.
