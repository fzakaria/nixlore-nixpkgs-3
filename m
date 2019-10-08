From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Backport Rust 1.38 to 19.09
Date: Tue, 08 Oct 2019 11:04:57 +0000
Message-ID: <70735.r298686707@nixpkgs.nixlore.dev>
In-Reply-To: <70735@nixpkgs.nixlore.dev>
References: <70735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70735#pullrequestreview-298686707
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We've had to update rust on stable before for firefox IIRC so unless we start keeping multiple versions it probably makes sense to also keep it updated. Some fixes like https://github.com/NixOS/nixpkgs/pull/70313 should also be backported if this goes through.

Reviewed-by: LnL7 <LnL7@users.noreply.github.com>
