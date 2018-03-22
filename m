From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-{5.2,5.3}: cross fixups, drop crossAttrs
Date: Thu, 22 Mar 2018 11:53:58 +0000
Message-ID: <37599.c375278148@nixpkgs.nixlore.dev>
In-Reply-To: <37599@nixpkgs.nixlore.dev>
References: <37599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37599#issuecomment-375278148
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angerman I'd like to merge this, feeling guilt-free for dropping crossAttrs cruft since it didn't even eval until https://github.com/dtzWill/nixpkgs/commit/681555c11c75337462703c5a2f936fd28ff82e20 .  That said, since you're working on Darwin and mingw thought I'd check before possibly introducing breakage.

Thoughts/objections?
