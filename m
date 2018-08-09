From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palp: Add darwin support
Date: Thu, 09 Aug 2018 18:57:36 +0000
Message-ID: <44829.c411861471@nixpkgs.nixlore.dev>
In-Reply-To: <44829@nixpkgs.nixlore.dev>
References: <44829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44829#issuecomment-411861471
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `substituteInPlace`, but one thing I still don't understand is why there is another makefile called `Makefile` that already has `cc=CC`, but also has other changes that make it not produce all the files that `installPhase` expects.
