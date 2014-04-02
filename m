From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cabal builder: enable SSE2 on i686
Date: Wed, 02 Apr 2014 21:47:51 +0000
Message-ID: <2111.c39388247@nixpkgs.nixlore.dev>
In-Reply-To: <2111@nixpkgs.nixlore.dev>
References: <2111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2111#issuecomment-39388247
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe. I can't really judge this, as I don't use such libs, and use haskell only a little, too. In general I prefer to be conservative, as i686 is IMO meant mainly for old HW, so there might be some cases without sse2. Mostly it doesn't matter, as programs getting significant benefits from such extensions do runtime checks to enable support for them.
