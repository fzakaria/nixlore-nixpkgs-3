From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pkgconfig: use same setupHook as pkgconfig
Date: Thu, 14 Feb 2019 08:06:32 +0000
Message-ID: <55722.c463531094@nixpkgs.nixlore.dev>
In-Reply-To: <55722@nixpkgs.nixlore.dev>
References: <55722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55722#issuecomment-463531094
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not think about the setupHook when I patched `pythonPackages.pkgconfig` and removed `pkgconfig` from `propagatedBuildInputs`. Don't know what the best solution is here. I suppose this is fine.
