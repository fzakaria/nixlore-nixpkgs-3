From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Required NixOS packages to build wine from source
Date: Sat, 12 Nov 2016 10:12:40 +0000
Message-ID: <20283.c260113534@nixpkgs.nixlore.dev>
In-Reply-To: <20283@nixpkgs.nixlore.dev>
References: <20283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20283#issuecomment-260113534
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mikael-andersson why just not use packaged wine? It should works for both just-add-patch case, as well as full override src attribute with snapshot. I try to keep wine in master up to date with unstable+staging releases
