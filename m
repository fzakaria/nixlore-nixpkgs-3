From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_unknown_hash_algorithm_=E2=80=98sha512=E2=80=99_when_--upgr?= =?utf-8?q?ade_to_16.03?=
Date: Tue, 10 May 2016 09:02:54 +0000
Message-ID: <15349.c218099762@nixpkgs.nixlore.dev>
In-Reply-To: <15349@nixpkgs.nixlore.dev>
References: <15349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15349#issuecomment-218099762
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try any `nixos-rebuild` action other than `dry-build`. It should fetch a version of Nix capable of understanding `sha512` first.
