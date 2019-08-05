From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: create data directory with correct permissions
Date: Mon, 05 Aug 2019 15:09:45 +0000
Message-ID: <66073.r270828637@nixpkgs.nixlore.dev>
In-Reply-To: <66073@nixpkgs.nixlore.dev>
References: <66073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66073#pullrequestreview-270828637
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I made that commit I was trying my best to do like for like. I'm not even sure how `cfg.dataDir` is created so I'll defer to the expertise of anyone who is familiar with this module and tyre service.
