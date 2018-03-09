From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/types: Fix coercedTo check
Date: Fri, 09 Mar 2018 12:54:19 +0000
Message-ID: <36638.c371804745@nixpkgs.nixlore.dev>
In-Reply-To: <36638@nixpkgs.nixlore.dev>
References: <36638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36638#issuecomment-371804745
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this adds both the check that `coerceFunc` succeeds, along with the `finalType` check on its result.
