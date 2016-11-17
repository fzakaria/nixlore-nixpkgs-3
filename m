From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc.withPackages: amend the derviation name
Date: Thu, 17 Nov 2016 15:45:16 +0000
Message-ID: <20463.c261282165@nixpkgs.nixlore.dev>
In-Reply-To: <20463@nixpkgs.nixlore.dev>
References: <20463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20463#issuecomment-261282165
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, then the question is: do we want the API to make such path computations possible? In case someone needs it, we could add another attribute, “compiler-name”, that holds the correct name of ghc, right?

I’ll add a comment.
