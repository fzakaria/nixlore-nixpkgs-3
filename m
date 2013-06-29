From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: update to version 7.31.0
Date: Sat, 29 Jun 2013 17:45:33 +0000
Message-ID: <678.c20233987@nixpkgs.nixlore.dev>
In-Reply-To: <678@nixpkgs.nixlore.dev>
References: <678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/678#issuecomment-20233987
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, I forgot to mention the openjdk and libunique errors happened even without my patch.  I'm bisecting to figure out what broke libunique right now.  I think the error is something about a macro being defined an not (warnings treated as errors) but I'm away from my nix computer right now.
