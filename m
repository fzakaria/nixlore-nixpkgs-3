From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: 0.30.1 -> 0.31.1
Date: Fri, 08 Nov 2019 09:37:50 +0000
Message-ID: <73031.c551462266@nixpkgs.nixlore.dev>
In-Reply-To: <73031@nixpkgs.nixlore.dev>
References: <73031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73031#issuecomment-551462266
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mind trying to see if we can build it using our 0.30 ?

According to upstream, $current can be compiled by $current - 1, so we could ideally dump the binary bootstrapper and use our version. Self-hosted ftw!
