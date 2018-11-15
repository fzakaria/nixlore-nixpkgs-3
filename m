From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] nss, libpng updates
Date: Thu, 15 Nov 2018 10:33:36 +0000
Message-ID: <50374.c438994359@nixpkgs.nixlore.dev>
In-Reply-To: <50374@nixpkgs.nixlore.dev>
References: <50374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50374#issuecomment-438994359
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two (and sqlite) will be all needed for FF 64 [in about four weeks from now](https://wiki.mozilla.org/Release_Management/Calendar)?  If so, I expect we can delay cherry-picking them to 18.09 by a couple weeks (to get even more confidence).

Encrypted SNI support :tada:  We might actually get reasonable DNS/hostname privacy in practice.
