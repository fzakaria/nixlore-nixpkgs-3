From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd.nix:_don=E2=80=99t_require_online?= =?utf-8?q?_for_multi-user.target?=
Date: Fri, 01 May 2020 15:01:32 +0000
Message-ID: <86273.c622423184@nixpkgs.nixlore.dev>
In-Reply-To: <86273@nixpkgs.nixlore.dev>
References: <86273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86273#issuecomment-622423184
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke a bazillion tests and potentially even more services.
I would like to ask for a bit more caution when doing these kinds of changes and not just looking at the seconds it takes to boot your local system. We can probably get that to zero by just removing all of your services.

@flokli and I will start looking into that now.
