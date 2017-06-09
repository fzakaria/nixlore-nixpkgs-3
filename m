From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.15.0 -> 1.17.0
Date: Fri, 09 Jun 2017 23:10:29 +0000
Message-ID: <26275.c307521547@nixpkgs.nixlore.dev>
In-Reply-To: <26275@nixpkgs.nixlore.dev>
References: <26275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26275#issuecomment-307521547
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently, I've tested that each of rust.rustc, rust.cargo, rustBeta.rustc, rustBeta.cargo, rustNightlyBin.rustc, rustNightlyBin.cargo build.

I've cheated in two ways
1 - rustBeta has tests disabled
2 - rustNightly is aliased to rustBeta

I don't think either of those is worth holding up the PR over.
