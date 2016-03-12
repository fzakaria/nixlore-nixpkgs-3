From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgit: 7.1.0 -> 7.1.2
Date: Sat, 12 Mar 2016 10:20:27 +0000
Message-ID: <13855.c195710450@nixpkgs.nixlore.dev>
In-Reply-To: <13855@nixpkgs.nixlore.dev>
References: <13855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13855#issuecomment-195710450
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derivation lacks a maintainer would you like to maintain it? If you're already editing it, it would be nice to move `makeWrapper` from `buildInputs` to `nativeBuildInputs`.

You've missed the `hg` postfix in your commit message. It should be `smartgithg: 7.1.0 -> 7.1.2`.
