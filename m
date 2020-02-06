From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: add deprecation notice for Perl VM tests
Date: Thu, 06 Feb 2020 11:46:51 +0000
Message-ID: <79335.r354390178@nixpkgs.nixlore.dev>
In-Reply-To: <79335@nixpkgs.nixlore.dev>
References: <79335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79335#pullrequestreview-354390178
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree with the intent of this PR.

Just concerned that the warning message may get lost as nixos tests are particularly noisy. Using `nix build` it might be useful, but `nix-build` will definitely blanket the warning with noise.

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
