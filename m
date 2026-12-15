From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 26.06.10 -> 26.12
Date: Tue, 15 Dec 2026 17:08:27 +0000
Message-ID: <602840.r6356219655@nixpkgs.nixlore.dev>
In-Reply-To: <602840@nixpkgs.nixlore.dev>
References: <602840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602840#pullrequestreview-6356219655
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've reviewed and tested locally on x86_64 (linux): builds fine, release signature and checksum is ok.

btw: reckless is broken without python3 on PATH, but it is the same on 26.06.10, I will fix it in a separate PR

Reviewed-by: seberm <seberm@users.noreply.github.com>
