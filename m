From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Mon, 10 May 2021 18:52:49 +0000
Message-ID: <23926.c837142197@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-837142197
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noting, as this is a search result for "Raspberry Pi" issues: the /boot folder is **not** using a discrete, and small, partition on the generic ARM SD images anymore (and hasn't for a while). It is assumed to be on the main rootfs, so basically "infinite" storage, or as much as fits on the rootfs at least.

(Not that this obsoletes this issue in whole, only for the specific ARM SD images issues.)
