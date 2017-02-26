From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-man-pages: skip compressed man pages
Date: Sun, 26 Feb 2017 13:11:09 +0000
Message-ID: <23087.c282554912@nixpkgs.nixlore.dev>
In-Reply-To: <23087@nixpkgs.nixlore.dev>
References: <23087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23087#issuecomment-282554912
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems OK, except that the referenced "ledger" problem won't be gone, as `share/man/*/` may be traversing symlinks to wherever, and we also don't want that, I believe.
