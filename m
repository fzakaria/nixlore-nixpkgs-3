From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Coq: 8.5pl2 -> 8.5pl3
Date: Wed, 02 Nov 2016 19:57:03 +0000
Message-ID: <20025.c257980548@nixpkgs.nixlore.dev>
In-Reply-To: <20025@nixpkgs.nixlore.dev>
References: <20025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20025#issuecomment-257980548
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi John. Thanks for the suggestion. With the last commit, you can get old PL versions by overriding the derivation, e.g., `coq_8_5.override { pl = "2"; }`. Would this be enough or did you have something else in mind?

Btw, `fiat_HEAD` seems to be compatible with 8.5pl3.
