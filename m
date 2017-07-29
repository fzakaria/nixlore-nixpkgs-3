From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Sat, 29 Jul 2017 12:25:15 +0000
Message-ID: <27209.c318827860@nixpkgs.nixlore.dev>
In-Reply-To: <27209@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#issuecomment-318827860
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's perfectly fine to allocate more resources to this jobset than to `staging`, because this jobset will run far less frequently. If anything, the number of shares allocated to `staging` should be *raised* because 0.13% isn't a lot, really. But that's something you should probably discuss with Eelco.
