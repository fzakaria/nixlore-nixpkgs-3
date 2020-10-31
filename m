From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: fix build reproducibility issues
Date: Sat, 31 Oct 2020 07:45:36 +0000
Message-ID: <66552.c719898730@nixpkgs.nixlore.dev>
In-Reply-To: <66552@nixpkgs.nixlore.dev>
References: <66552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66552#issuecomment-719898730
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be great to fix this reproducibility issue. Am I correct that the tar issue was fixed in autogen 5.18.14 so that patch is no longer needed?
https://salsa.debian.org/debian/autogen/-/commit/e430285604ad57ab7fcde89369727864c7ff6355#4481a1b92971c5a17cc30bdc3c5c120f22a2e8f5
If so, then I think the timeout configure flag alone will make this reproducible!
