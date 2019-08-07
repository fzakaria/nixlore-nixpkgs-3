From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yder: 1.4.6 -> 1.4.7
Date: Wed, 07 Aug 2019 10:45:22 +0000
Message-ID: <65966.c519043999@nixpkgs.nixlore.dev>
In-Reply-To: <65966@nixpkgs.nixlore.dev>
References: <65966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65966#issuecomment-519043999
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, it works!
It's not the prettiest solution but I think fixing it would need a rewrite of upstream's integration of their tests with Cmake. Not sure yet how.
`DYLD_FALLBACK_LIBRARY_PATH` might not work with MacOS' [System Integrity Protection](https://developer.apple.com/library/archive/documentation/Security/Conceptual/System_Integrity_Protection_Guide/RuntimeProtections/RuntimeProtections.html)
