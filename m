From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkt-bitbucket: init at 0.43.1
Date: Wed, 21 Oct 2026 12:25:30 +0000
Message-ID: <558761.c6315845426@nixpkgs.nixlore.dev>
In-Reply-To: <558761@nixpkgs.nixlore.dev>
References: <558761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558761#issuecomment-6315845426
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021122530._7ZN8GcyCNFDoOkCS4IFt89IBfZrgPrJsvbBGiSGP5A@z>

Could we create one commit for each logical unit? Squash the `bkt-bitbucket: enable __structuredAttrs` commit.

For example:

- `maintainers: add avivsinai`
- `bkt-bitbucket: init at 0.33.0`

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions for more details.
