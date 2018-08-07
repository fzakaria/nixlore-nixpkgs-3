From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Tue, 07 Aug 2018 22:40:40 +0000
Message-ID: <29441.c411225817@nixpkgs.nixlore.dev>
In-Reply-To: <29441@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#issuecomment-411225817
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aww, I hate to be the bearer of bad news:

 * https://github.com/NixOS/nixpkgs/pull/41425
 * https://github.com/NixOS/nixpkgs/pull/44639

Two PRs were merged (one fixing an issue in the other :/) today, and the first one added a feature.

I don't think the merge will be too hard. Tell me if you won't or can't merge.

I was about to merge this to master since seemingly nobody will be able to test the Yubikey support (tried getting in touch with a possible user, they didn't reply).

Once updated, I'll do one last build+test to confirm everything's in working order and merge.
