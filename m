From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] urbit: 0.4.5 -> 0.6.0
Date: Wed, 25 Jul 2018 18:08:37 +0000
Message-ID: <43799.r140435515@nixpkgs.nixlore.dev>
In-Reply-To: <43799@nixpkgs.nixlore.dev>
References: <43799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43799#pullrequestreview-140435515
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it’s best to avoid bootstrap scripts. Nix should already bootstrap everything for you. We have meson and ninja built so that you shouldn’t have to specify a buildPhase at all.
