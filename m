From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] but: 0.22.3 -> 0.23.7
Date: Mon, 21 Dec 2026 15:20:50 +0000
Message-ID: <603275.r6443031242@nixpkgs.nixlore.dev>
In-Reply-To: <603275@nixpkgs.nixlore.dev>
References: <603275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603275#pullrequestreview-6443031242
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221152050.zneVLhhTxStVpOBNtUYX6RGB2IYDuneGo46GdySLXfU@z>

Approved.

`OPENSSL_NO_VENDOR = true` could be removed, as `cargoSetupHook` already sets it since #537108. Otherwise LGTM.

Reviewed-by: ilkecan <ilkecan@users.noreply.github.com>
