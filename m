From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK31: 3.1.0 -> 3.1.2
Date: Thu, 30 May 2019 11:41:39 +0000
Message-ID: <62147.c497301750@nixpkgs.nixlore.dev>
In-Reply-To: <62147@nixpkgs.nixlore.dev>
References: <62147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62147#issuecomment-497301750
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If just the compat options are different, maybe filtering them out (and asserting that they aren't set) in the 3.1 derivation would be nicer.

I'm not sure though how you can override a derivation and changing the function signature though.
