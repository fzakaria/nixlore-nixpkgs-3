From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.rocksdb-haskell won't compile on OSX
Date: Sat, 24 Dec 2016 22:23:45 +0000
Message-ID: <21215.c269102591@nixpkgs.nixlore.dev>
In-Reply-To: <21215@nixpkgs.nixlore.dev>
References: <21215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21215#issuecomment-269102591
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed by https://github.com/NixOS/nixpkgs/pull/21351, but `meta.platforms` does not include darwin so it's still marked as broken. I'm not sure where that comes from.

/cc @peti
