From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpfpm: allow configuring PHP package per-pool
Date: Mon, 04 Jun 2018 11:21:30 +0000
Message-ID: <41440.c394320556@nixpkgs.nixlore.dev>
In-Reply-To: <41440@nixpkgs.nixlore.dev>
References: <41440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41440#issuecomment-394320556
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @wmertens,

Thanks for this!
I never created a PR for this as this is imo a backward incompatible change. Can you work your magic and add a compatibility update so that this won't break existing configurations when people don't need to specify a custom phpPackage?

Thanks!
