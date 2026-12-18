From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.11] evince: 48.4 -> 48.6, enable tests
Date: Fri, 18 Dec 2026 17:41:17 +0000
Message-ID: <604250.r6415283249@nixpkgs.nixlore.dev>
In-Reply-To: <604250@nixpkgs.nixlore.dev>
References: <604250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604250#pullrequestreview-6415283249
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218174117.x-sWPZi3s4YW3DMTsn0z3s36AbUdZXbFWreITXwq0gc@z>

Approved.

- Change should be acceptable for the release
- Verified that `evince` builds on `x86_64-linux`
- Verified basic functionality of all binaries in `$out/bin` on `x86_64-linux`

Security tracker issue: https://github.com/NixOS/nixpkgs/issues/603656

Reviewed-by: thunze <thunze@users.noreply.github.com>
