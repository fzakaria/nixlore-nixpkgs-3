From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: 0.2.19 -> 0.2.20 (mpris enabled)
Date: Mon, 11 Nov 2019 16:22:53 +0000
Message-ID: <73042.c552512336@nixpkgs.nixlore.dev>
In-Reply-To: <73042@nixpkgs.nixlore.dev>
References: <73042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73042#issuecomment-552512336
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would indeed solve the problem. But there are the obvious disadvantages to clearing the cache: songs need to be recached and credentials need to be added again. If the problem I ran into is rare enough then perhaps such a quickfix is not worth it? I do not know what to prefer here.
