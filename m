From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd.nix:_don=E2=80=99t_require_online?= =?utf-8?q?_for_multi-user.target?=
Date: Sat, 02 May 2020 04:02:39 +0000
Message-ID: <86273.c622664953@nixpkgs.nixlore.dev>
In-Reply-To: <86273@nixpkgs.nixlore.dev>
References: <86273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86273#issuecomment-622664953
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not just looking at the seconds it takes to boot your local system

IMHO, this is not what this is about. The main issue as I see it, is that while we can use upstream's units, the `[Install]` section is not used and therefore has to be specified in nixos, so over time we slowly drifting away from what upstream recommends. In this case, there isn't one (geoclue is dbus activated) but the general principle still stands.
