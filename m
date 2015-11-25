From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] w3m and ranger fixes
Date: Wed, 25 Nov 2015 18:38:38 +0000
Message-ID: <11222.c159696965@nixpkgs.nixlore.dev>
In-Reply-To: <11222@nixpkgs.nixlore.dev>
References: <11222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11222#issuecomment-159696965
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think my PR (https://github.com/NixOS/nixpkgs/pull/11236) subsumes much of this, with the exception of touching the names in all-packages.

Regarding the names, I'd suggest having `w3m` be minimal, and have `w3mFull` (or something along those lines) be w3m with all of the bells and whistles.

I would suggest pulling in my PR, and then layering on these changes. How does that sound?
