From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: fix #41106
Date: Sat, 16 May 2020 22:20:14 +0000
Message-ID: <87982.c629713271@nixpkgs.nixlore.dev>
In-Reply-To: <87982@nixpkgs.nixlore.dev>
References: <87982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87982#issuecomment-629713271
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looksk like I hit the wrong thing: xpra-wrapped starts by assigning `sys.argv[0]`.
