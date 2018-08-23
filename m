From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.18 -> 1.19.1
Date: Thu, 23 Aug 2018 04:50:42 +0000
Message-ID: <41848.c415289865@nixpkgs.nixlore.dev>
In-Reply-To: <41848@nixpkgs.nixlore.dev>
References: <41848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41848#issuecomment-415289865
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dtzWill would you mind sharing your expression ? I would like to get mendeley working as normal to prepare a presentation and I would be curious to see a buildFHSUserEnv expression at the same time since I never used it.

sorry for delay, this should do the trick: https://github.com/dtzWill/nixpkgs/releases/tag/mendeley-userenv-fix-pdf-viewer-messy

LMK if it helps or doesn't! Good luck!

Oh actually here's a small touchup, but same thing: https://github.com/dtzWill/nixpkgs/tree/experimental/mendeley-userenv-kludgery

This should get you started:

```
$ nix-env -f https://github.com/dtzWill/nixpkgs/archive/experimental/mendeley-userenv-kludgery.tar.gz -iA mendeley
```

The `.desktop` doesn't work I don't think? But should run okay, does for me O:).
