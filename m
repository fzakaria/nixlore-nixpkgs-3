From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd.nix:_don=E2=80=99t_require_online?= =?utf-8?q?_for_multi-user.target?=
Date: Fri, 01 May 2020 15:04:00 +0000
Message-ID: <86273.c622424122@nixpkgs.nixlore.dev>
In-Reply-To: <86273@nixpkgs.nixlore.dev>
References: <86273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86273#issuecomment-622424122
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir I was thinking the same thing with

> I wonder how many services will get a changed behavior (undesirable) from online not being requried for multi-user.target.

TBH, I think reverts are more peaceful on master and then recombine the changes.
