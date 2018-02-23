From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib, treewide: Add missing MIPS arches, and fix existing usage
Date: Fri, 23 Feb 2018 22:11:04 +0000
Message-ID: <35247.c368153178@nixpkgs.nixlore.dev>
In-Reply-To: <35247@nixpkgs.nixlore.dev>
References: <35247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35247#issuecomment-368153178
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do, because it saves me sorting out what a reasonable configuration might be if I wanted to quickly test targeting mips32 O:).

But that's not a great reason-- I think ideally a suitable "basic" configuration (setting kernelArch) would be automagically inferred from the basic triple?

Anyway don't think this should block on account of any of this, I was just eager to give it a go :).
