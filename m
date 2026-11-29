From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/swap: allow using fallocate for swapfiles
Date: Sun, 29 Nov 2026 17:07:26 +0000
Message-ID: <589996.r6103896698@nixpkgs.nixlore.dev>
In-Reply-To: <589996@nixpkgs.nixlore.dev>
References: <589996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589996#pullrequestreview-6103896698
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129170726.6_k0wD2WF4yu6odDBFWfQ--vLtgBso-4JIjX49HdjuM@z>

Approved.

- Diffs look good to me
- Tested it by running the tests, I don't think I would have manually tested more. The tests check that it has the right size and that it is used as swap.

Reviewed-by: mBornand <mBornand@users.noreply.github.com>
