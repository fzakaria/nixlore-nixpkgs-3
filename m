From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix typo that breaks resume
Date: Fri, 31 Jul 2015 15:04:42 +0000
Message-ID: <9056.c126720070@nixpkgs.nixlore.dev>
In-Reply-To: <9056@nixpkgs.nixlore.dev>
References: <9056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9056#issuecomment-126720070
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: mistyping into something that _is_ defined is much less likely, especially when one minimizes scope sizes, and adding a strong type-checking would decrease the probability even more.

Perl doesn't sound as a significant enough improvement in terms of finding errors before running, but maybe it's just because I know too little about it (or about a suitable lint-like tool for it).
