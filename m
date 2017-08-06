From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 8.17.6 -> 9.4.5
Date: Sun, 06 Aug 2017 13:17:29 +0000
Message-ID: <27159.c320506444@nixpkgs.nixlore.dev>
In-Reply-To: <27159@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159#issuecomment-320506444
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding #19828, that's strange, I don't have this problem on my (6 month old) nixpkgs fork.

When is 17.09 planned to ship ? And is a fix for the ruby-env a blocker for it ? Also, do we have an issue dedicated to the broken ruby-env ?

I'll start by updating this PR to the latest gitlab version and marking it as broken. I'll then check out the debian package and see if I can avoid using bundix altogether with it.
