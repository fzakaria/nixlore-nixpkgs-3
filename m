From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/types: Fix coercedTo check
Date: Mon, 23 Apr 2018 13:06:49 +0000
Message-ID: <36638.c383568283@nixpkgs.nixlore.dev>
In-Reply-To: <36638@nixpkgs.nixlore.dev>
References: <36638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36638#issuecomment-383568283
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the improved documentation.
But I’d really like @nbp to give his opinion on the doubling of the coerce function. We don’t use `coercedTo` a lot in nixpkgs, so maybe the overhead is not bad enough for it to be a blocker.
