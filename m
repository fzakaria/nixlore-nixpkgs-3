From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/znapzend: Use generic mbuffer path
Date: Fri, 08 May 2020 17:32:29 +0000
Message-ID: <87280.c625929905@nixpkgs.nixlore.dev>
In-Reply-To: <87280@nixpkgs.nixlore.dev>
References: <87280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87280#issuecomment-625929905
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think znapzend should also be usable on non-NixOS systems, for either source or target, and this would not work in favor of that.

Does znapzend work with a non-absolute path perhaps? That would be better
