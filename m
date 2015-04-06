From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Mon, 06 Apr 2015 19:27:17 +0000
Message-ID: <7212.c90205595@nixpkgs.nixlore.dev>
In-Reply-To: <7212@nixpkgs.nixlore.dev>
References: <7212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7212#issuecomment-90205595
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created #7220 with my thoughts, which would subsume this series of pull requests. (In fact, we might want to back out bed68ea21ea090791a247155f689bab9f7a0c6c8/#7189 right now as well, so it doesn't slip by annoyingly.)
