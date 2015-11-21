From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Use per-derivation sandbox profiles
Date: Sat, 21 Nov 2015 12:51:18 +0000
Message-ID: <11001.c158636092@nixpkgs.nixlore.dev>
In-Reply-To: <11001@nixpkgs.nixlore.dev>
References: <11001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11001#issuecomment-158636092
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pikajude Isn't generate-framework-profile inherently impure? Why is that here and not part of the build hook? It being here will mean the derivation will be different if instantiated on different versions.
