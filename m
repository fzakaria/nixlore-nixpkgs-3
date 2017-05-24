From: "mateon1" <mateon1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.4.6 -> 0.4.9
Date: Wed, 24 May 2017 15:27:58 +0000
Message-ID: <26064.c303759944@nixpkgs.nixlore.dev>
In-Reply-To: <26064@nixpkgs.nixlore.dev>
References: <26064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26064#issuecomment-303759944
X-GitHub-Login: mateon1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer No problem, it seems that linux builds on travis succeeded, so I think the `NIX_SSL_CERT_FILE` fixed it. Also, this PR was tested with sandboxing, while the last one was not.
