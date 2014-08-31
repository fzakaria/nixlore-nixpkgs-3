From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Higan - a quick&dirty workaround
Date: Sun, 31 Aug 2014 12:30:02 +0000
Message-ID: <3886.c53986384@nixpkgs.nixlore.dev>
In-Reply-To: <3886@nixpkgs.nixlore.dev>
References: <3886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3886#issuecomment-53986384
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing at a time!
1 - The higan wrapping script is really a hack. My other idea is to create a higan-config.sh script to write out stuff to $HOME. It will be my next commit.

2 - I am a lazy programmer :) but I'm reading higan sources to figure out how to solve the hardcoded paths problem. Until then, the workaround is perfectly acceptable (except in the case of a massive upgrade of higan itself).
