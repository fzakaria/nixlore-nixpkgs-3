From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/sshd:_only_include_AuthorizedKeysCommand_?= =?utf-8?q?and_AuthorizedKeysComm=E2=80=A6?=
Date: Wed, 08 Feb 2023 17:36:31 +0000
Message-ID: <82621.c1422996387@nixpkgs.nixlore.dev>
In-Reply-To: <82621@nixpkgs.nixlore.dev>
References: <82621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82621#issuecomment-1422996387
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am thinking of removing these options: now that we have openssh.settings, we dont need nixpkgs support for it: the user can set services.openssh.settings.AuthorizedKeyCommand and the validation of the config will raise an alarm if the user forgot to set AuthorizedKeysCommandUser. What do you think ?
