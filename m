From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Janestreet 0.9
Date: Sun, 28 May 2017 20:30:05 +0000
Message-ID: <25658.c304538256@nixpkgs.nixlore.dev>
In-Reply-To: <25658@nixpkgs.nixlore.dev>
References: <25658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25658#issuecomment-304538256
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm almost sure that the fixed I have pushed should solve the problem on Darwin so I've rebased to integrate it in the right commit.
I've also added a commit making patdiff a top-level package. IMO it makes sense since it is a command-line tool that can be useful to anyone, not just OCaml developers.
This has the additional advantage that it has re2 as a dependency so now Travis should build it and confirm us that it works on all platforms.
