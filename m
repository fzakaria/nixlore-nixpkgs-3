From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] linuxPackages.rtl88x2bu: 0-unstable-2026-10-27 -> 0-unstable-2026-12-04
Date: Fri, 01 Jan 2027 22:51:55 +0000
Message-ID: <610337.r6586548771@nixpkgs.nixlore.dev>
In-Reply-To: <610337@nixpkgs.nixlore.dev>
References: <610337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610337#pullrequestreview-6586548771
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff equals #598467. nixpkgs-review: 8 of 9 built; linuxPackages_latest (Linux 7.4) fails with the same cfg80211 key_type error on the release-26.11 base (pre-existing, fixed by #610084 and its backport). Module check on linuxPackages: 88x2bu.ko.xz present, vermagic 6.18.71.

Reviewed-by: otavio <otavio@users.noreply.github.com>
