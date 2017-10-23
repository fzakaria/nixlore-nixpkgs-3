From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Printer Drivers for Canon Printers
Date: Mon, 23 Oct 2017 06:41:51 +0000
Message-ID: <30707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30707
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's not much packages that address printing in nixpkgs at the moment, especially for canon printers. The arch wiki lists many printer drivers that may have to be used for the different models.

I spent some time trying to get NixOS printing to IRADVC5540i, but nothing I tried worked.

It appears that this uses the UFR2 generic printer, and for other distros, they can use the official software listed in the canon website for linux computers, but how would we approach packaging all of these?

Especially with regards to authentication, Canon printer wants a department ID and PIN, but using CUPS + gutenprint + avahi, doesn't show any prompt for this information.

This one addresses the department id and pin but for non-nixos linux: http://pitak.net/blog/2014/11/20/canon-printer-department-id-job-accounting/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30707
