From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: standardize multi-versioning suffix pattern in all-packages.nix
Date: Wed, 26 Jan 2022 10:34:02 +0000
Message-ID: <17625.c1022070625@nixpkgs.nixlore.dev>
In-Reply-To: <17625@nixpkgs.nixlore.dev>
References: <17625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17625#issuecomment-1022070625
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should definitely change the docs to something else because it's out of touch by two orders of magnitude.

8 attributes satisfy `[a-zA-Z]-[0-9]+(-[0-9]+)+ =.`  (`nix-2-5`)
689 attributes satisfy `[a-zA-Z]_[0-9]+(_[0-9]+)+ =` (`nix_2_5`)
17 attributes satisfy `[a-zA-Z]-[0-9]+(_[0-9]+)+ =` (`nix-2_5`)
