From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: pass LDFLAGS_EX_BE for cross builds
Date: Mon, 21 Dec 2026 08:39:40 +0000
Message-ID: <605270.c7906485122@nixpkgs.nixlore.dev>
In-Reply-To: <605270@nixpkgs.nixlore.dev>
References: <605270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605270#issuecomment-7906485122
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you share something of a reproducer? I can't even cross-compile PostgreSQL to musl on master right now, because of a build error for sqlite, somewhere in the chain.
