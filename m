From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Additions to the Idris platform
Date: Wed, 25 May 2016 20:09:47 +0000
Message-ID: <15706.c221691999@nixpkgs.nixlore.dev>
In-Reply-To: <15706@nixpkgs.nixlore.dev>
References: <15706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15706#issuecomment-221691999
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, I missed that this was two commits!

Yeah, eventually having colon separated IDRIS_LIBRARY_PATH is the obvious solution here.

Re directory scan: I think idris is the first language specific platform added since nix directory walking was available. I'm not sure why it reduces discoverability or customization, can you expand on those? You could always add overrides in default.nix, for example.
