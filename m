From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: NixOS:Properties
Date: Fri, 30 Sep 2016 02:20:15 +0000
Message-ID: <13334.c250642748@nixpkgs.nixlore.dev>
In-Reply-To: <13334@nixpkgs.nixlore.dev>
References: <13334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13334#issuecomment-250642748
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, the following are not present in lib so should be ignored:
- mkNotdef
- mkThenElse
- mkAlways
- mkHeader
- mkFooter

Not in that list but present in lib, so should be be documented:
- mkOptionDefault: priority 1001
- mkAssert: no trace of usage, to be deprecated?
- mkBefore: priority 500
- mkAfter: priority 1500
