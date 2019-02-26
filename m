From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.beaker: 1.8.0 -> 1.10.0
Date: Tue, 26 Feb 2019 14:14:27 +0000
Message-ID: <50537.c467453794@nixpkgs.nixlore.dev>
In-Reply-To: <50537@nixpkgs.nixlore.dev>
References: <50537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50537#issuecomment-467453794
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative is to ignore `tests.test_cache.test_upgrade` for macOS since also upstream does not seems to be keen in fixing it. `dbm` support seems to be only a small part of the library after all.
