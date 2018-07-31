From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove composableDerivation, closes #18763
Date: Tue, 31 Jul 2018 06:52:13 +0000
Message-ID: <44116.c409114758@nixpkgs.nixlore.dev>
In-Reply-To: <44116@nixpkgs.nixlore.dev>
References: <44116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44116#issuecomment-409114758
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The helper functions  `defaultOverridableDelayableArgs` and `overridableDelayableArgs` are still referenced in `lib/tests/misc.nix` and `lib/default.nix`.
