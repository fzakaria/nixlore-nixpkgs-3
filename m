From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homely: init at 0.15.3
Date: Wed, 25 Nov 2020 15:28:43 +0000
Message-ID: <49054.r538605781@nixpkgs.nixlore.dev>
In-Reply-To: <49054@nixpkgs.nixlore.dev>
References: <49054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49054#pullrequestreview-538605781
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Builds and runs for me. Upstream has released 0.16 in the meantime (sorry).

As written, this derivation uses Python 2, which is undesirable, but if you take Mic92 and my suggestions then this should be good-to-go.
