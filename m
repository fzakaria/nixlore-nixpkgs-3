From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate can cause huge closures
Date: Fri, 06 Sep 2019 01:04:47 +0000
Message-ID: <53026.c528665257@nixpkgs.nixlore.dev>
In-Reply-To: <53026@nixpkgs.nixlore.dev>
References: <53026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53026#issuecomment-528665257
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't think so, because the problem is that there are references to build tools (ie. compilers), not unused Cargo crates.
