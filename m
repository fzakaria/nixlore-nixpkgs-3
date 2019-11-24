From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove pandoc-placetable from broken packages section
Date: Sun, 24 Nov 2019 23:07:19 +0000
Message-ID: <74050.c557938256@nixpkgs.nixlore.dev>
In-Reply-To: <74050@nixpkgs.nixlore.dev>
References: <74050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74050#issuecomment-557938256
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@durgaBahadur Thanks for this fix.

`aeson` currently doesn't compile, so adding `aeson` as `dontCheck` looks like it makes sense.  They are doing the same thing on stackage lts-14:

https://github.com/commercialhaskell/stackage-constraints/blob/20e71330fb3b70c2c8ea6130961e92954782823e/lts/14/15.yaml#L18806-L18812
