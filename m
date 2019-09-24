From: "cstich" <cstich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy-gmusic: failed with exit code 25
Date: Tue, 24 Sep 2019 12:43:40 +0000
Message-ID: <63861.c534540627@nixpkgs.nixlore.dev>
In-Reply-To: <63861@nixpkgs.nixlore.dev>
References: <63861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63861#issuecomment-534540627
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mopidy-GMusic 3.0.0 doesn't work due to API changes, and 4.0.0 isn't on PyPi. We should either remove it or update it to master.

Maybe I am missing something but how can `nix-shell --pure -p mopidy mopidy-mopify mopidy-gmusic --run mopidy` work?
