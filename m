From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Clean up git-series packaging, use OpenSSL 1.1
Date: Fri, 18 Oct 2019 21:28:02 +0000
Message-ID: <71334.r304145970@nixpkgs.nixlore.dev>
In-Reply-To: <71334@nixpkgs.nixlore.dev>
References: <71334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71334#pullrequestreview-304145970
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, though upstream really needs to make a release soon. Things like having problems with latest rust and OpenSSL 1.1 isn't going to be good for them. Judging from recent commit activity I hope there will be one.

We could update to an unstable commit, but patching is just really the best way to go.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
