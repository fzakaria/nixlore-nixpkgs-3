From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install 1.24 attempts to create /homeless-shelter/.cabal/config causing builds to break
Date: Sun, 12 Jun 2016 09:28:23 +0000
Message-ID: <16144.c225422439@nixpkgs.nixlore.dev>
In-Reply-To: <16144@nixpkgs.nixlore.dev>
References: <16144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16144#issuecomment-225422439
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I typically set `export HOME=$TMP` to work around these kind of issues.
