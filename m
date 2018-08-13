From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "nixos: rename system.{stateVersion,defaultChannel} -> system.nixos.\1"
Date: Mon, 13 Aug 2018 06:42:39 +0000
Message-ID: <44107.c412422309@nixpkgs.nixlore.dev>
In-Reply-To: <44107@nixpkgs.nixlore.dev>
References: <44107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44107#issuecomment-412422309
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yes, but every change comes with a price and risks paid by current users.  In _this_ case I'm not convinced the improvement is significant enough, though I would probably choose to put these two together with the other `system.nixos.*` options _if_ the options were new.
