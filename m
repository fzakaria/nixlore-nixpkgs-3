From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Fri, 12 Jun 2015 11:33:52 +0000
Message-ID: <8299.c111463281@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-111463281
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To summarize "what we can change/decide if we want this" from a wall of text above:
- Would we want this to be opt-in or opt-out?
- Do we want to add everything in runtime, check soversions and hope that it would work, or add libraries one by one?
