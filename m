From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: use tmpfiles.d to wipe QML cache
Date: Sat, 14 Jul 2018 18:16:09 +0000
Message-ID: <43243.c405040732@nixpkgs.nixlore.dev>
In-Reply-To: <43243@nixpkgs.nixlore.dev>
References: <43243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43243#issuecomment-405040732
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems fine to me!

> Upgrades to plasma/sddm/qt would sometimes make sddm segfault and a fix was attempted in dae2600 which does not seem to work.

At one time it did work; do we know why it stopped working? My concern is that this may stop working too; that's not a barrier to merging, but it would be nice if we could head off future problems.
