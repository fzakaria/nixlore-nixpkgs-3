From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.11] clightning: 26.06.10 -> 26.06.11
Date: Tue, 15 Dec 2026 17:10:06 +0000
Message-ID: <602841.r6356250932@nixpkgs.nixlore.dev>
In-Reply-To: <602841@nixpkgs.nixlore.dev>
References: <602841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602841#pullrequestreview-6356250932
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've reviewed and tested locally on x86_64-linux: builds fine, version is v26.06.11, signature and checksum is ok.

reckless is broken without python3 on PATH - I will fix it in a separate PR (same as in https://github.com/NixOS/nixpkgs/pull/602840#pullrequestreview-6356219655 ).

Reviewed-by: seberm <seberm@users.noreply.github.com>
