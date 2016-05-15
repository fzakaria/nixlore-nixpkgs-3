From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python: autogenerate PyPI source data (2)
Date: Sun, 15 May 2016 16:24:48 +0000
Message-ID: <15007.c219295438@nixpkgs.nixlore.dev>
In-Reply-To: <15007@nixpkgs.nixlore.dev>
References: <15007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15007#issuecomment-219295438
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been playing on converting the rubygems to nix. Converting all 800k of them to json metadata would take 3.2GB. That's just for the sha256, description, license and homepage. Maybe it's enough to just store the sha256 base32 hashes, in which case it would only take 40MB of non-compressible data. What do you think ? My playground project is at https://github.com/zimbatm/rubygems2nix
