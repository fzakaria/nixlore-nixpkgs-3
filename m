From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: 1.3.0 -> 1.3.1
Date: Tue, 15 Dec 2026 14:10:20 +0000
Message-ID: <602591.c7737763178@nixpkgs.nixlore.dev>
In-Reply-To: <602591@nixpkgs.nixlore.dev>
References: <602591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602591#issuecomment-7737763178
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I was thinking, since the server.js is the only unfree part, could we not move most the drv over to a stremio-unwrapped package? (So we can have it cached)
