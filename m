From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: new functions to build numpy and scipy
Date: Thu, 04 Feb 2016 20:40:36 +0000
Message-ID: <12826.c180040273@nixpkgs.nixlore.dev>
In-Reply-To: <12826@nixpkgs.nixlore.dev>
References: <12826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12826#issuecomment-180040273
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar @adnelson comments?
Note that I chose to use functions instead of override because there generally is something that needs to be patched with each version, thereby making it difficult to choose a 'base version' to override.
