From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipmunk: 6.1.5 -> 7.0.0
Date: Sat, 02 May 2015 13:18:27 +0000
Message-ID: <7662.c98356567@nixpkgs.nixlore.dev>
In-Reply-To: <7662@nixpkgs.nixlore.dev>
References: <7662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7662#issuecomment-98356567
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The travis error is unrelated, as far as I can tell. xmoto is the only reverse dependency of chipmunk, and it builds & runs just fine for me (though I believe it actually uses a bundled version of chipmunk), so I fail to see how this update could cause any problems.
