From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: fix shebang lines for portability
Date: Sat, 29 Aug 2015 08:11:47 +0000
Message-ID: <9509.c135960434@nixpkgs.nixlore.dev>
In-Reply-To: <9509@nixpkgs.nixlore.dev>
References: <9509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9509#issuecomment-135960434
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prefetch script are used with fixed-output derivations, so I don't think this will rebuild anything. We'll see.
