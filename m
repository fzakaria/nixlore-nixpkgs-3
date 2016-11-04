From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt56.qtwebengine, qt57.qtwebengine: make them build
Date: Fri, 04 Nov 2016 00:22:04 +0000
Message-ID: <20010.c258313161@nixpkgs.nixlore.dev>
In-Reply-To: <20010@nixpkgs.nixlore.dev>
References: <20010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20010#issuecomment-258313161
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I made a patch that does that and it worked (at least on my system) but it is bigger then either update.py. I feel like it might just be better to make a patch that replaces "update.sh" with "./update.sh" because "scripts/./update.sh" is still valid and then we are messing with the least possible lines of code.
