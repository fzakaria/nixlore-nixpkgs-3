From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd.nix:_don=E2=80=99t_require_online?= =?utf-8?q?_for_multi-user.target?=
Date: Fri, 24 Jul 2020 12:21:19 +0000
Message-ID: <86484.c663511926@nixpkgs.nixlore.dev>
In-Reply-To: <86484@nixpkgs.nixlore.dev>
References: <86484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86484#issuecomment-663511926
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which modules are affected? As a quick fix all the tests could re-introduce this dependency in their own configuration.
