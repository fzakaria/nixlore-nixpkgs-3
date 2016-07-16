From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 6.9.3-9 -> 6.9.5-2
Date: Sat, 16 Jul 2016 10:40:35 +0000
Message-ID: <16958.c233124498@nixpkgs.nixlore.dev>
In-Reply-To: <16958@nixpkgs.nixlore.dev>
References: <16958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16958#issuecomment-233124498
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But still, imagetragic.com claims our policy patch was enough to fix security. BTW, it seems better to remove that patch on updating.

The major update should be tested with reverse dependencies before merging; I think build-time testing should be enough in this case.
