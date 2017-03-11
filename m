From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel-config: enable vanilla PaX ports
Date: Sat, 11 Mar 2017 22:32:12 +0000
Message-ID: <20965.c285905522@nixpkgs.nixlore.dev>
In-Reply-To: <20965@nixpkgs.nixlore.dev>
References: <20965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20965#issuecomment-285905522
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some background on usercopy: https://lwn.net/Articles/695991/. The author of the port claims no measurable performance impact, but I'm unaware of any comprehensive benchmarking.
