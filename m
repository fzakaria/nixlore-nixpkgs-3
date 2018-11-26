From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.9.6 -> 0.10.0
Date: Mon, 26 Nov 2018 19:49:14 +0000
Message-ID: <50597.c441773838@nixpkgs.nixlore.dev>
In-Reply-To: <50597@nixpkgs.nixlore.dev>
References: <50597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50597#issuecomment-441773838
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok you probably know better than me since you're the maintainer. True there is no service module service for this but people might rely on nixpkgs outside of NixOS too. It seems it's the same binary providing `ark server [options]` too, no?
But I guess people using this know what they're doing.
