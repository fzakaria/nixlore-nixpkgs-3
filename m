From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Sun, 30 Dec 2018 00:02:56 +0000
Message-ID: <53043.c450529717@nixpkgs.nixlore.dev>
In-Reply-To: <53043@nixpkgs.nixlore.dev>
References: <53043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53043#issuecomment-450529717
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zx2c4 I say you doing some similar work only after i opened this PR.
Any thoughts?

I feel like using wg-quick to get the default and safe behaviour around routing/dns/etc. is not a bad approach.
This should help to avoid "works on my machine" issues between distros.
