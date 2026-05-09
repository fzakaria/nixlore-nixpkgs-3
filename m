From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printer Drivers for Canon Printers
Date: Sat, 09 May 2026 15:54:32 +0000
Message-ID: <30707.c4412924828@nixpkgs.nixlore.dev>
In-Reply-To: <30707@nixpkgs.nixlore.dev>
References: <30707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30707#issuecomment-4412924828
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified 2026-05: substantively addressed.

The broad ask (Canon printer driver coverage) is now in nixpkgs:
- `canon-cups-ufr2` (v6.20) — official UFR2 CUPS driver, covers the iR-ADV line including C5540i
- `cnijfilter2` and `cnijfilter_4_00` — inkjet drivers
- `canon-capt` — older CAPT laser printers

The Department ID / PIN authentication concern from the comments is a narrow sub-feature that would be better tracked as its own focused issue if anyone still needs it. Canon scanning is also a different stack (SANE + proprietary). Closing as completed.
