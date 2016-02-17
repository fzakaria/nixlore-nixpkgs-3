From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.falcon: removes dependencies
Date: Wed, 17 Feb 2016 14:14:59 +0000
Message-ID: <13068.c185222876@nixpkgs.nixlore.dev>
In-Reply-To: <13068@nixpkgs.nixlore.dev>
References: <13068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13068#issuecomment-185222876
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, circular dependencies...
Currently this package seems to build. I was even able to enable tests. 

Am I correct that you're trying to update a single package but also need to update its dependencies? If that's the case, then I recommend making a single PR with separate commits for the updates.
