From: "vlstill" <vlstill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sqliteodbc
Date: Sun, 27 Oct 2013 07:54:42 +0000
Message-ID: <1122.c27164678@nixpkgs.nixlore.dev>
In-Reply-To: <1122@nixpkgs.nixlore.dev>
References: <1122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1122#issuecomment-27164678
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my understanding of given expession it seems to be usable only in nixos. Wouldn't it make most sense to have standalone package + links to its derivation in unixODBCDrivers's deriv artibute? It seems to me that no-one is updating drivers (psqlodbc is both standalone and driver, with different versions -- drivers version badly outdated).
