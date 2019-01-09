From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pylast: 2.4.0 -> 3.0.0
Date: Wed, 09 Jan 2019 23:25:02 +0000
Message-ID: <53553.c452907891@nixpkgs.nixlore.dev>
In-Reply-To: <53553@nixpkgs.nixlore.dev>
References: <53553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53553#issuecomment-452907891
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pylast` killed python3 support this release https://github.com/pylast/pylast/issues/265.

This leaves `mopidy-iris` broken if merged. Relevant discussion can be seen [here](https://github.com/jaedb/Iris/issues/275#issuecomment-443238253) and [here](https://github.com/mopidy/mopidy/issues/779).
