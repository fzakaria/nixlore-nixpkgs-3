From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_netsurf:_3.5_=E2=86=92_3.9?=
Date: Sat, 03 Aug 2019 17:13:09 +0000
Message-ID: <65360.c517940467@nixpkgs.nixlore.dev>
In-Reply-To: <65360@nixpkgs.nixlore.dev>
References: <65360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65360#issuecomment-517940467
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And, yeah, I saw `NETSURF_UA_FORMAT_STiRING`, even without the typo, I'm unsure about adding such a change. This only makes the already strong fingerprinting stronger, by making a really specific user agent string for Netsurf+NixOS. I think keeping the default is likely better in that respect. It's not something specific to Netsurf, User Agent strings should probably become much less specific overall.
