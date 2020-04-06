From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox fails to build on latest master if compiled with a AMD EPYC 7401P CPU
Date: Mon, 06 Apr 2020 19:42:41 +0000
Message-ID: <84283.c609998160@nixpkgs.nixlore.dev>
In-Reply-To: <84283@nixpkgs.nixlore.dev>
References: <84283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84283#issuecomment-609998160
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running some more `creduce` (and crashing \*it\* as well), i ended up with a smaller (but less reliable) test case, stored in the same gist. I can actually only get this to reproduce with a larger command line, which i also stored there. This is a super confusing error.
