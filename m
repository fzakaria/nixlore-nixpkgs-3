From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Steam:_unable_to_input_umlauts_and_=E2=82=AC?=
Date: Thu, 11 Jul 2019 20:09:13 +0000
Message-ID: <63832.c510635382@nixpkgs.nixlore.dev>
In-Reply-To: <63832@nixpkgs.nixlore.dev>
References: <63832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63832#issuecomment-510635382
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam apps somehow drop locales. The `LOCALE_ARCHIVE` env variable is not set in games launched by Steam. `Half-Life: Source` runs but complains, `Torchlight 2` doesn't even start because of this.
