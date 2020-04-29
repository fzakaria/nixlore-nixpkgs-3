From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd.nix:_don=E2=80=99t_require_online?= =?utf-8?q?_for_multi-user.target?=
Date: Wed, 29 Apr 2020 08:23:50 +0000
Message-ID: <86273.c621060650@nixpkgs.nixlore.dev>
In-Reply-To: <86273@nixpkgs.nixlore.dev>
References: <86273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86273#issuecomment-621060650
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder how many services will get a changed behavior (undesirable) from online not being requried for multi-user.target.

Some might, but then those services have to be fixed with an explicit dependency. @matthewbauer is doing the right thing here.
