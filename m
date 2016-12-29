From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages: bleach 1.4.3 -> 1.5
Date: Thu, 29 Dec 2016 08:41:46 +0000
Message-ID: <21450.c269598526@nixpkgs.nixlore.dev>
In-Reply-To: <21450@nixpkgs.nixlore.dev>
References: <21450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21450#issuecomment-269598526
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh, why did I merge that bump in the first place; its causing nothing but trouble. I'll see if we can somehow revert to an older version of `html5lib` that doesn't have the CVE.
