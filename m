From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.10 -> 4.7.12
Date: Sun, 24 Feb 2019 14:49:36 +0000
Message-ID: <55890.c466783529@nixpkgs.nixlore.dev>
In-Reply-To: <55890@nixpkgs.nixlore.dev>
References: <55890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55890#issuecomment-466783529
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes:
- we have no `meta.maintainers`, even though the package/service seems relatively important (I imagine);
- release notes for 4.7.11 suggested that the 4.7 branch is about its EOL, so it might be a good time to upgrade, possibly before 19.03 fork-off, though security patches will probably still be available, so I expect it's not too urgent.
