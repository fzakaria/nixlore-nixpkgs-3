From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add haskell-lambdabot
Date: Mon, 16 Jul 2012 09:26:55 +0000
Message-ID: <49.c7001812@nixpkgs.nixlore.dev>
In-Reply-To: <49@nixpkgs.nixlore.dev>
References: <49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49#issuecomment-7001812
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dmalikov, this expression doesn't compile because it depends on a package 'brainfuck' that we don't have in Nixpkgs. Did you try to actually build it?
