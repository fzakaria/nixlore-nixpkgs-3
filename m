From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Sun, 06 Oct 2019 06:14:56 +0000
Message-ID: <68135.c538715705@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-538715705
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c00w Got it, thank you for bringing me up to speed.

If one of the dependencies was re-tagged upstream, it could lead to a mismatch between what's cached and what's coming direct. Not everyone treats tags as immutable, I guess Git needs to force it to be this way! See discussion here https://github.com/kubernetes/test-infra/pull/13918#issuecomment-522624183.
