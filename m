From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: 2018-07-01 -> 2020-02-15
Date: Sat, 11 Apr 2020 23:25:48 +0000
Message-ID: <83711.c612534327@nixpkgs.nixlore.dev>
In-Reply-To: <83711@nixpkgs.nixlore.dev>
References: <83711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83711#issuecomment-612534327
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Turns out there is a different way to load libfive into guile, not sure if there is a `guile.withPackages` or something, to help with this.

The guile modules don't seem to have installed (nor in the original), https://github.com/libfive/libfive/issues/336
