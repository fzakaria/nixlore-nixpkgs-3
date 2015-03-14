From: "manpages" <manpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cockatrice
Date: Sat, 14 Mar 2015 10:33:26 +0000
Message-ID: <6801.c80290167@nixpkgs.nixlore.dev>
In-Reply-To: <6801@nixpkgs.nixlore.dev>
References: <6801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6801#issuecomment-80290167
X-GitHub-Login: manpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, if anyone cares about this package (I just made it to be able to install cockatrice from official repo tbh), a good idea would be to make three distinct (?) packages — 
- servatrice (that will sate cmake flags to "don't build client, build server");
- cockatrice (that will build client and oracle);
- cockatriceFull (ditto)

Ofc, those will be just three calls to the same function in default.nix.
