From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stage-1.nix_/_mktemp:_failed_to_create_directory_via_templa?= =?utf-8?q?te_=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_?= =?utf-8?q?system?=
Date: Sat, 29 Oct 2022 02:40:11 +0000
Message-ID: <73404.c1295696742@nixpkgs.nixlore.dev>
In-Reply-To: <73404@nixpkgs.nixlore.dev>
References: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-1295696742
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not involved in the release process so my thoughts don't count for much, but I think there's a real case to make this a release blocker, given that it makes the experience worse for first-time users.

Regardless of whether it's designated a blocker, I'd strongly encourage anyone who has the background on install internals to take a look at this, both because it's one of the ugliest things I've encountered when running NixOS systems, and because it appears to violate build hygiene, which is a hole in the theoretical underpinnings of nix.
