From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Support more than 99 nodes in NixOS tests & export toHex and toBase
Date: Mon, 20 Jul 2020 12:09:26 +0000
Message-ID: <85635.c660987818@nixpkgs.nixlore.dev>
In-Reply-To: <85635@nixpkgs.nixlore.dev>
References: <85635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85635#issuecomment-660987818
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No.  as Bas already noted this starts breaking at _10_ nodes; not _100_ without this fix. Adding an  assertion `< 100` will not be enough.
