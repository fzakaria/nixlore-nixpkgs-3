From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_unknown_hash_algorithm_=E2=80=98sha512=E2=80=99_when_--upgr?= =?utf-8?q?ade_to_16.03?=
Date: Tue, 10 May 2016 12:01:09 +0000
Message-ID: <15349.c218136987@nixpkgs.nixlore.dev>
In-Reply-To: <15349@nixpkgs.nixlore.dev>
References: <15349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15349#issuecomment-218136987
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have Firefox in your configuration? That's the only package in 16.03 that currently uses a sha-512 hash. Maybe we should revert that to sha-1/256.
