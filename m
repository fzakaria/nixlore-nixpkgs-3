From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qt5: 5.9.3 -> 5.10.0
Date: Wed, 10 Jan 2018 23:15:46 +0000
Message-ID: <33297.c356769759@nixpkgs.nixlore.dev>
In-Reply-To: <33297@nixpkgs.nixlore.dev>
References: <33297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33297#issuecomment-356769759
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell this increases the memory usage by almost 200mb causing the evaluator to hit the default heapsize limit.
