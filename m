From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Tue, 29 Oct 2019 10:08:37 +0000
Message-ID: <71291.c547347142@nixpkgs.nixlore.dev>
In-Reply-To: <71291@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#issuecomment-547347142
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced on x86_64.

Not sure where this is coming from though :/ ~Searching for "41.4.0" in nixpkgs does not yields any result.~

~Looks like we'll need to bisect that.~

501314c9e8b2dcecc76b5eb7a8fcae6b425efbe8 might be related. @FRidh I'm not familiar with this part of the toolchain. Any idea about what could happen here?
