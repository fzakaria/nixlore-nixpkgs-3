From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHC pax fixes
Date: Thu, 15 Dec 2016 20:09:55 +0000
Message-ID: <21163.c267430772@nixpkgs.nixlore.dev>
In-Reply-To: <21163@nixpkgs.nixlore.dev>
References: <21163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21163#issuecomment-267430772
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Patch 'ghcHEAD' as well
* Looks like 8.x only need to paxmark the ghc/haddock binaries (not the bits about non-executable stack)

I believe this is good to go now.
