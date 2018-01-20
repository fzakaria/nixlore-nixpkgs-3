From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: fix cross compilation
Date: Sat, 20 Jan 2018 11:18:38 +0000
Message-ID: <33813.c359164118@nixpkgs.nixlore.dev>
In-Reply-To: <33813@nixpkgs.nixlore.dev>
References: <33813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33813#issuecomment-359164118
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My example was bad, I was more interested in changing the platform like ` platform = lib.systems.platforms.pc64_simplekernel; }'` which works with your answer \o/
I am glad I asked since the answer is not so trivial. I'll add it to the manual as it is handy until kernel config becomes easier. Once again my apologies for having hijacked the thread.
