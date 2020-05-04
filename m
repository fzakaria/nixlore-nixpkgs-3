From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linode-cli: Fix sha256 hash for openapi spec
Date: Mon, 04 May 2020 19:46:57 +0000
Message-ID: <86823.r405294595@nixpkgs.nixlore.dev>
In-Reply-To: <86823@nixpkgs.nixlore.dev>
References: <86823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86823#pullrequestreview-405294595
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Instead of just updating the hash, I suggest instead grabbing it from a stable url/fixed commit from here: https://github.com/linode/linode-api-docs

That way, it won't change arbitrarily for us.
