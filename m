From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris package missing gmp.h, can't compile hello world.
Date: Mon, 22 Apr 2019 22:48:30 +0000
Message-ID: <54579.c485578916@nixpkgs.nixlore.dev>
In-Reply-To: <54579@nixpkgs.nixlore.dev>
References: <54579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54579#issuecomment-485578916
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mhwombat Yes, the PR linked above (#58319) fixes this, but I'm not sure what to do with it, because it breaks Darwin in weird ways.
