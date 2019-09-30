From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Mon, 30 Sep 2019 07:42:51 +0000
Message-ID: <67187.c536443514@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-536443514
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, one additional thought. By default, TileDB uses Intel TBB for parallelism. It may be worth testing with TBB disabled by adding `cmakeFlags = [ "-DTILEDB_TBB=OFF" ];` to the build expression.

hi @ihnorton ,

tiledb Tests are still failing even after `cmakeFlags = [ "-DTILEDB_TBB=OFF" ];`
Thanks.
