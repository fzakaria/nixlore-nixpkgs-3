From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/wezterm: init
Date: Tue, 15 Dec 2026 15:59:19 +0000
Message-ID: <599780.r6354910402@nixpkgs.nixlore.dev>
In-Reply-To: <599780@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780#pullrequestreview-6354910402
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215155919.0M-KNyekudBPZXb-z8gsyLK_4nf6397ooF_rmRmQ4lM@z>

Changes requested.

> Is that all? This is the first time I'm submitting a program module that's actually fully functional. Is my title appropriate? Are my commits in order?

suggestion(blocking): drop [8af1aa9](https://github.com/NixOS/nixpkgs/commit/8af1aa97d811b4e8fc77861c61760a22039290c0), it is the plymouth change already merged in [#583386](https://github.com/NixOS/nixpkgs/pull/583386). Rebase on master and this is 3 commits again

typo(blocking): `colorSchme` at https://github.com/NixOS/nixpkgs/blob/3559344de619676f1eb03cf9f3b19fe5ea4873a3/nixos/modules/programs/wezterm.nix#L35 should be `colorScheme`
