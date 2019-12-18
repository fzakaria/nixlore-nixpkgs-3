From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awstats: refactor module
Date: Wed, 18 Dec 2019 19:18:57 +0000
Message-ID: <73959.c567172474@nixpkgs.nixlore.dev>
In-Reply-To: <73959@nixpkgs.nixlore.dev>
References: <73959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73959#issuecomment-567172474
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aristaeus all folders under `/var/lib/awstats` are coming out as `744` with permissions. I think we need `755` or such?
