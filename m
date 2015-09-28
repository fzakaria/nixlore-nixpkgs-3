From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: ensure multiprocessing being built with darwin sandbox
Date: Mon, 28 Sep 2015 18:03:05 +0000
Message-ID: <10111.c143827837@nixpkgs.nixlore.dev>
In-Reply-To: <10111@nixpkgs.nixlore.dev>
References: <10111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10111#issuecomment-143827837
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python2.6 was broken on stdenvDarwinPure + sandbox for other reason, so I'm going to resolve those only if / when I need it
