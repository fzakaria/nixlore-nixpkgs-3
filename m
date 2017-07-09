From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/=E2=80=A6/swap.nix:_don't_create_a_LUKS_h?= =?utf-8?q?eader_for_randomEncryption?=
Date: Sun, 09 Jul 2017 12:03:28 +0000
Message-ID: <27188.c313915902@nixpkgs.nixlore.dev>
In-Reply-To: <27188@nixpkgs.nixlore.dev>
References: <27188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27188#issuecomment-313915902
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edef1c:
> I have no interest in adding complexity, whereas that PR adds a bunch of it along __with a breaking config change.__

To be true on this #25999 does not break the user config because it uses `coercedTo` meaning that `randomEncryption = true` stays a valid setting which is mapped to `randomEncryption.enable = true`.
