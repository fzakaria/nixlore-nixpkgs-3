From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Use per-derivation sandbox profiles
Date: Sat, 21 Nov 2015 19:16:04 +0000
Message-ID: <11001.c158673344@nixpkgs.nixlore.dev>
In-Reply-To: <11001@nixpkgs.nixlore.dev>
References: <11001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11001#issuecomment-158673344
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you mean by "it's never substituted". Derivations will have a different `__sandboxProfile` string on different systems, right? That will result in a different hash.
