From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Thu, 22 Aug 2019 16:39:46 +0000
Message-ID: <67187.c523982950@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-523982950
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tdenniston Thanks for your response. We had initially tried with tiledb 1.6.2 only. But we were stuck at tiledb shared library build itself. We had to manually include map file in one or two files to build library itself.this is similar to  https://github.com/TileDB-Inc/TileDB/issues/1312 so we later moved back to version 1.5.1.
