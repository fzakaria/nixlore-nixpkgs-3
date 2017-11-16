From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/virtualisation/gcp:_Use_lib/make-disk-ima?= =?utf-8?q?ge_for_building_Google=E2=80=A6?=
Date: Thu, 16 Nov 2017 15:22:28 +0000
Message-ID: <23233.r77149507@nixpkgs.nixlore.dev>
In-Reply-To: <23233@nixpkgs.nixlore.dev>
References: <23233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23233#pullrequestreview-77149507
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It's a pity this wasn't/isn't merged yet. Is there a specific reason?

IMO, there is a dire need to refactor image building which is really convoluted. This is the logical first step and I use pretty much the same script to build my own images.

EDIT: I see that the similar changes were actually merged. At this moment this PR is obsolete and should be closed.

Reviewed-by: 1pakch <1pakch@users.noreply.github.com>
