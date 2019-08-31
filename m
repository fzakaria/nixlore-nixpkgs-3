From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2.25.0 -> 3.0.0
Date: Sat, 31 Aug 2019 17:36:11 +0000
Message-ID: <67838.c526850978@nixpkgs.nixlore.dev>
In-Reply-To: <67838@nixpkgs.nixlore.dev>
References: <67838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67838#issuecomment-526850978
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blitz it's because the bower2nix resolver doesn't have the exact same heuristic as bower. Since bower and bower2nix are deprecated it's also not worth investing too much time into fixing those. It would be best if upstream could move all their dependencies to npm.
