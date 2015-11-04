From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network Manager vs wpa_supplicant
Date: Wed, 04 Nov 2015 16:38:34 +0000
Message-ID: <10804.c153786106@nixpkgs.nixlore.dev>
In-Reply-To: <10804@nixpkgs.nixlore.dev>
References: <10804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10804#issuecomment-153786106
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this by design?

Actually it's possible that `wpa_supplicant` (standalone) is disabled on the **graphical** liveCD intentionally in exchange for NM instead (by default). I don't have a clue how those two go well together.
