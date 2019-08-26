From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Mon, 26 Aug 2019 22:37:10 +0000
Message-ID: <65283.c525060060@nixpkgs.nixlore.dev>
In-Reply-To: <65283@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#issuecomment-525060060
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it doesn't look as if anyone has any magic solutions, and this is just collecting dust. There is still the problem of the icky symlinks in `/usr/local/bin`. Other than code-hygiene considerations however I don't think that should be a block for merging, as it is gated behind a flag the user has to search for and enable, and it doesn't have any non-cosmetic effects on a real system.
We could make enabling it harder anyway, either by explicitly mentioning it in the docs, or even addding an additional `x2goserver.enableUglyCompatShimSymlinks` flag. Do you think that would be enough to get this over the goal line @Infinisil?
