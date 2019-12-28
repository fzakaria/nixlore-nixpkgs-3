From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: fix hash
Date: Sat, 28 Dec 2019 22:11:43 +0000
Message-ID: <76618.c569455021@nixpkgs.nixlore.dev>
In-Reply-To: <76618@nixpkgs.nixlore.dev>
References: <76618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76618#issuecomment-569455021
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Node doesn't provide on-disk reproducibility guarantees AFAIK. And since hydra doesn't build rambox we are more likely to see this issue. Note that only two packages use that fetchNodeModules fetcher.
