From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ntlm-auth: 1.0.3 -> 1.4.0 to fix build
Date: Sat, 28 Mar 2020 14:10:05 +0000
Message-ID: <83560.c605452327@nixpkgs.nixlore.dev>
In-Reply-To: <83560@nixpkgs.nixlore.dev>
References: <83560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83560#issuecomment-605452327
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog looks relatively innocuous and does not appear to have any breaking changes:
https://github.com/jborean93/ntlm-auth/releases

I've built all the reverse dependencies successfully with `nixpkgs-review` above, and they pass their build/test -- but I don't actually use this pkg personally and haven't done any manual end-to-end integration testing.
