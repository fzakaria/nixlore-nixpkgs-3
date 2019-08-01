From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: always use ld.gold
Date: Thu, 01 Aug 2019 07:50:12 +0000
Message-ID: <65510.c517166492@nixpkgs.nixlore.dev>
In-Reply-To: <65510@nixpkgs.nixlore.dev>
References: <65510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65510#issuecomment-517166492
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: for moving to ld.gold (for GHC)!  They seem to treat it as an important build option (kinda surprised it's not the default, shrug) so I don't think we'd be going out on much of a limb here.

On the subject of linkers other than ld.bfd, i'm curious what folks involved in GHC more closely (OP and such) and who might passively see the sorts of bugs/chatter/activity for early ideas-- any idea if LLD works, has benefits here, or any such tidbits?
