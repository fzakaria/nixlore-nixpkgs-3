From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dwarf Fortress updates
Date: Sat, 23 Jan 2016 21:02:43 +0000
Message-ID: <12339.c174222291@nixpkgs.nixlore.dev>
In-Reply-To: <12339@nixpkgs.nixlore.dev>
References: <12339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12339#issuecomment-174222291
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, while I see the string-specifier idea as somewhat redundant, it seems very much fine to me! I've implemented it so that you can use either a package or a string as `theme` argument -- check it out. I've also redone checksums thing and rebased atop current `master`.
