From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rocksdb: Build with MinGW
Date: Fri, 15 Nov 2019 23:28:29 +0000
Message-ID: <73316.c554569005@nixpkgs.nixlore.dev>
In-Reply-To: <73316@nixpkgs.nixlore.dev>
References: <73316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73316#issuecomment-554569005
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK this now builds RocksDB, but references a PR commit that I'll probably have to rebase away because https://github.com/facebook/rocksdb/pull/6027 doesn't pass their CI. Should I just vendor the patch then?
