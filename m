From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: 8.6 -> 8.7
Date: Sun, 14 Apr 2019 19:09:11 +0000
Message-ID: <54690.c483042982@nixpkgs.nixlore.dev>
In-Reply-To: <54690@nixpkgs.nixlore.dev>
References: <54690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54690#issuecomment-483042982
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gmpy2 beta release seems to be a while off yet. I don't want to hold back the sage release any longer and gmpy2 only has a handful of reverse dependencies. I'll merge if a final `nix-review` passes for this PR.
