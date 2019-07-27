From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fix haskellPackages.c2hsc tests: Cannot find executable '/usr/bin/gcc'
Date: Sat, 27 Jul 2019 19:29:13 +0000
Message-ID: <63764.c515707887@nixpkgs.nixlore.dev>
In-Reply-To: <63764@nixpkgs.nixlore.dev>
References: <63764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63764#issuecomment-515707887
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream fix merged. I wonder if we should still provide a wrapper, though, so that it will work even if the user doesn't have `gcc` installed in their profile?
