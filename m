From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] public-inbox: init at 1.2.0
Date: Tue, 17 Dec 2019 11:26:38 +0000
Message-ID: <75799.r333169803@nixpkgs.nixlore.dev>
In-Reply-To: <75799@nixpkgs.nixlore.dev>
References: <75799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75799#pullrequestreview-333169803
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

perl packages file doesn't seem generated so you could use ${version} in the urls instead of hardcoding it.

I was able to init and index https://lore.kernel.org/netdev/20191213230022.28144-1-mathew.j.martineau@linux.intel.com/ but didn't test further as I am not familiar with public-inbox yet. Looks ok.

Reviewed-by: teto <teto@users.noreply.github.com>
