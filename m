From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix CVE-2019-15718
Date: Tue, 03 Sep 2019 23:41:43 +0000
Message-ID: <68032.c527681325@nixpkgs.nixlore.dev>
In-Reply-To: <68032@nixpkgs.nixlore.dev>
References: <68032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68032#issuecomment-527681325
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. This should probably be followed up by a full systemd upgrade against `staging` (?)

I am already working on systemd v243 at https://github.com/andir/nixpkgs/tree/systemd-v243 & https://github.com/andir/systemd/tree/nixos-v243. It currently fails with some install error. Must have missed a case in the new version bump. This has to be done with care and patience so we do not cause more harm then good. I'll work on that during the next days.
