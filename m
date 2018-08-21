From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New lib.makeFullPerlPath function
Date: Tue, 21 Aug 2018 13:02:07 +0000
Message-ID: <45260.c414665580@nixpkgs.nixlore.dev>
In-Reply-To: <45260@nixpkgs.nixlore.dev>
References: <45260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45260#issuecomment-414665580
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Given the comment by @nbp I thought we would use the version by @Infinisil which referenced closePropagation:

`makeFullPerlPath = deps: makePerlPath (lib.misc.closePropagation deps);`
