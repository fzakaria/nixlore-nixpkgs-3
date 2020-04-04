From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Sat, 04 Apr 2020 14:46:59 +0000
Message-ID: <72074.c609039453@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#issuecomment-609039453
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe github is wrong again? My guess is that it would be best to

It's because master has been merged into this branch, however the PR points to staging I guess.

@teto,

Evaluation errors etc can be found at the corresponding hydra jobset: https://hydra.nixos.org/jobset/nixpkgs/structured-attrs

If you have a google-account you may login there to trigger evals. If you want to fix builds as well, you may want to check the delta of failing packages between trunk and structured attrs (this can be done using the `Compare to...` button: https://hydra.nixos.org/eval/1579112?compare=trunk)
