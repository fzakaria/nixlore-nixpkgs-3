From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/misc/cups/drivers: add brother mfcl3770cdw
Date: Sun, 10 Feb 2019 18:50:49 +0000
Message-ID: <55531.c462160454@nixpkgs.nixlore.dev>
In-Reply-To: <55531@nixpkgs.nixlore.dev>
References: <55531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55531#issuecomment-462160454
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

Quick question / heads-up, depending: does your printer driver hard-code some settings, e.g. page size to A4? See #53027 and [a discourse post](https://discourse.nixos.org/t/brother-2395dw-printer-driver-setup/1790).

My Brother printer's driver, and a couple other user's is seemingly disregarding the settings set in the print. As far as I was concerned, this was hard to spot until I realized what was going on.

Thanks.

(Additionally, looks like there's a merge conflict.)
