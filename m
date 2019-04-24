From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 3.7.0 -> 3.7.1
Date: Wed, 24 Apr 2019 09:04:12 +0000
Message-ID: <60015.r229983472@nixpkgs.nixlore.dev>
In-Reply-To: <60015@nixpkgs.nixlore.dev>
References: <60015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60015#pullrequestreview-229983472
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Upstream introduced a backwards incompatible change in 3.7.0 and reverted it in 3.7.1. It's a patch version bump so there shouldn't be any backwards incompatible changes in this one. Looking at google/mozc#460, It's clear this will fix #60011. I think nixos/nixpkgs#59662 should be reverted here. It would also be nice to check `fcitx-engines.*` and `ibus-engines.*` automatically whenever their inputs change, but I don't know how to do that.
