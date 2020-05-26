From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _3mux: 0.2.0 -> 1.0.1
Date: Tue, 26 May 2020 22:35:01 +0000
Message-ID: <86309.c634316383@nixpkgs.nixlore.dev>
In-Reply-To: <86309@nixpkgs.nixlore.dev>
References: <86309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86309#issuecomment-634316383
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured it out: `3mux` cross-compiles to darwin if `CGO_ENABLED = 1`
