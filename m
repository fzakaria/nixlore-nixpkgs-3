From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrefly: 1.4.1 -> 1.5.2
Date: Tue, 15 Dec 2026 15:39:50 +0000
Message-ID: <595980.c7740496088@nixpkgs.nixlore.dev>
In-Reply-To: <595980@nixpkgs.nixlore.dev>
References: <595980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595980#issuecomment-7740496088
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream checked it and believed it to be an OOM issue. can we use `debug` profile for `checkPhase` only, while keeping `release` profile for `buildPhase`?

Also, new version is out again 😅
