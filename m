From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ja2-stracciatella: 0.15.1 -> 0.16.1
Date: Fri, 10 Aug 2018 01:24:35 +0000
Message-ID: <43567.r145078826@nixpkgs.nixlore.dev>
In-Reply-To: <43567@nixpkgs.nixlore.dev>
References: <43567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43567#pullrequestreview-145078826
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't have the data files to launch it, but the binary does work, and the launcher does show its window.

The updated derivation looks fine, not 100% sure if there's anything weird or wrong with the structure with regards to how `libstracciatella` is built, but I personally don't think there's anything wrong. For now, I'll defer this judgement to someone with more experience though.

LGTM

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
