From: "tdenniston" <tdenniston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Fri, 23 Aug 2019 13:18:05 +0000
Message-ID: <67187.c524311821@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-524311821
X-GitHub-Login: tdenniston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Rakesh4G if possible could you please try building the TileDB branch at https://github.com/TileDB-Inc/TileDB/tree/ttd/test-missing-include-fix? Commit hash `21279ea5a24cabc60d0ab6c75ad0e19db6004967`. The branch is based off of TileDB 1.6.2 and if it fixes the build issue for you, we will include it in release 1.6.3.
