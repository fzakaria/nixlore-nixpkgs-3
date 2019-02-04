From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Set absolute sonames
Date: Mon, 04 Feb 2019 10:35:58 +0000
Message-ID: <45105.c460200041@nixpkgs.nixlore.dev>
In-Reply-To: <45105@nixpkgs.nixlore.dev>
References: <45105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45105#issuecomment-460200041
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to rebase pretty easily, but may need to be updated for non-conflict reasons such as marking other gcc versions `noAbsoluteSoname` (why do these need special handling? do other compilers or runtimes?)

Sure would be great to have this, it's silly for nix to know precisely what libraries to use but every program does a (depending on how you count, n^2) search to rediscover this information.

Anyway I probably don't need to argue for this to the folks on this PR already anyway haha but just a reminder :D.
