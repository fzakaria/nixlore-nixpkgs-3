From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: enable codegen units and parallel building
Date: Sat, 07 Jan 2017 20:58:02 +0000
Message-ID: <21742.c271109710@nixpkgs.nixlore.dev>
In-Reply-To: <21742@nixpkgs.nixlore.dev>
References: <21742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21742#issuecomment-271109710
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember only commenting that line. Didn't see any problems after that. Before that I didn't use rust so I don't know :)

Is codegen=10 really necessary? Where did you find that number? Quick google search gives me:
> Where parallel codegen does help, the optimum number of codegen units is nearly always 4. Occasionally 2 is better, but that is rare. I've never seen >4 give an advantage. (Measured across a bunch of different crates and a few different machines, more data would be nice here).
https://internals.rust-lang.org/t/parallel-codegen-plans/2253
