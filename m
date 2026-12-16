From: "thislooksfun" <thislooksfun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] discord: Fix updater patch to align with the new updater
Date: Wed, 16 Dec 2026 02:55:24 +0000
Message-ID: <602224.r6364082792@nixpkgs.nixlore.dev>
In-Reply-To: <602224@nixpkgs.nixlore.dev>
References: <602224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602224#pullrequestreview-6364082792
X-GitHub-Login: thislooksfun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216025524.aarObWszCYALXW9_ZK2zfTxamEUYqQLNzUO9f8lzyi8@z>

Approved.

Can confirm: running Discord without this patch (stable `nixos-26.11` on `x86_64-linux`) errors. With this patch it works just fine.

Reviewed-by: thislooksfun <thislooksfun@users.noreply.github.com>
