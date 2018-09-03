From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] Revert "arrow-cpp: 0.9.0 -> 0.10.0"
Date: Mon, 03 Sep 2018 19:40:34 +0000
Message-ID: <45991.c418183011@nixpkgs.nixlore.dev>
In-Reply-To: <45991@nixpkgs.nixlore.dev>
References: <45991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45991#issuecomment-418183011
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

let's start the build again, x86_64-linux got lost somehow
@GrahamcOfBorg build arrow-cpp python2Packages.pyarrow python3Packages.pyarrow parquet-cpp
