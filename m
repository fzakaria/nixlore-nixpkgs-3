From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.03] dpdk: 17.11.2 -> 17.11.9, addressing CVE-2019-14818
Date: Mon, 16 Dec 2019 03:11:39 +0000
Message-ID: <73580.r332322788@nixpkgs.nixlore.dev>
In-Reply-To: <73580@nixpkgs.nixlore.dev>
References: <73580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73580#pullrequestreview-332322788
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM but what about 19.09?

That still has the vulnerable version: https://github.com/NixOS/nixpkgs/blob/cfc23a2904c4da90ef28354868e6c2f5904fba22/pkgs/os-specific/linux/dpdk/default.nix#L11

Reviewed-by: nh2 <nh2@users.noreply.github.com>
