From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.bustle: fix building on Hydra
Date: Mon, 27 Jan 2020 04:56:16 +0000
Message-ID: <78559.c578591465@nixpkgs.nixlore.dev>
In-Reply-To: <78559@nixpkgs.nixlore.dev>
References: <78559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78559#issuecomment-578591465
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good use of `lib.pipe` btw.  I'll have to remember to start using this in my own code.
